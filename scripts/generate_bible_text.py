#!/usr/bin/env python3
"""Generate the complete offline Catholic Bible corpus from the pinned eBible BPM USFM package.

The source package is public domain, but eBible.org marks this Portuguese translation
as a draft under active revision. This script keeps that status visible in the app.
"""
from __future__ import annotations

import hashlib
import json
import re
import unicodedata
import zipfile
from collections import OrderedDict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SOURCE = ROOT / "assets/source/porbrbsl_usfm_2026-08-19.zip"
OUTPUT = ROOT / "lib/data/bible_text_generated.dart"
SOURCE_URL = "https://ebible.org/Scriptures/porbrbsl_usfm.zip"
SOURCE_DETAILS = "https://ebible.org/details.php?id=porbrbsl"
EXPECTED_SHA256 = "52eae6cc562494ac9d68e618e271ff764628dec34017cc2a4f37fd446f3e66bd"
EXPECTED_SIZE = 1_868_556
EXPECTED_WORKS = 81

# Map the 73 books of the Catholic canon to the corresponding USFM work.
# ESG and DAG are the Greek forms of Esther and Daniel, preserving the
# additions included in the Catholic canon. The shorter Hebrew forms are
# deliberately not imported as separate books.
SOURCE_TO_BOOK_ID = OrderedDict([
    ("GEN", "gen"), ("EXO", "exo"), ("LEV", "lev"), ("NUM", "num"),
    ("DEU", "deu"), ("JOS", "jos"), ("JDG", "jdg"), ("RUT", "rut"),
    ("1SA", "1sa"), ("2SA", "2sa"), ("1KI", "1ki"), ("2KI", "2ki"),
    ("1CH", "1ch"), ("2CH", "2ch"), ("EZR", "ezr"), ("NEH", "neh"),
    ("TOB", "tob"), ("JDT", "jdt"), ("ESG", "est"), ("1MA", "1ma"),
    ("2MA", "2ma"), ("JOB", "job"), ("PSA", "psa"), ("PRO", "pro"),
    ("ECC", "ecc"), ("SNG", "sng"), ("WIS", "wis"), ("SIR", "sir"),
    ("ISA", "isa"), ("JER", "jer"), ("LAM", "lam"), ("BAR", "bar"),
    ("EZK", "eze"), ("DAG", "dan"), ("HOS", "hos"), ("JOL", "joe"),
    ("AMO", "amo"), ("OBA", "oba"), ("JON", "jon"), ("MIC", "mic"),
    ("NAM", "nah"), ("HAB", "hab"), ("ZEP", "zep"), ("HAG", "hag"),
    ("ZEC", "zec"), ("MAL", "mal"), ("MAT", "mat"), ("MRK", "mrk"),
    ("LUK", "luk"), ("JHN", "jhn"), ("ACT", "act"), ("ROM", "rom"),
    ("1CO", "1co"), ("2CO", "2co"), ("GAL", "gal"), ("EPH", "eph"),
    ("PHP", "php"), ("COL", "col"), ("1TH", "1th"), ("2TH", "2th"),
    ("1TI", "1ti"), ("2TI", "2ti"), ("TIT", "tit"), ("PHM", "phm"),
    ("HEB", "heb"), ("JAS", "jas"), ("1PE", "1pe"), ("2PE", "2pe"),
    ("1JN", "1jn"), ("2JN", "2jn"), ("3JN", "3jn"), ("JUD", "jud"),
    ("REV", "rev"),
])

CHAPTER_RE = re.compile(r"^\\c\s+(\d+)\s*$", re.MULTILINE)
VERSE_RE = re.compile(r"^\\v\s+(\d+)(?:-(\d+))?\s+", re.MULTILINE)
NOTE_RE = re.compile(r"\\(?:f|x)\s[\s\S]*?\\(?:f|x)\*")
SECTION_RE = re.compile(r"(?m)^[ \t]*\\(?:s[1-4]?|ms[1-4]?|mr|sr)\s+([^\r\n]+)")
PARAGRAPH_RE = re.compile(r"(?m)^[ \t]*\\(?:p|m|pi[1-4]?|mi|q[1-4]?|qr|qc|qm[1-4]?|li[1-4]?|b|nb)\b")


def strip_usfm(value: str) -> str:
    # Footnotes and cross-references are source apparatus, not verse text.
    value = NOTE_RE.sub(" ", value)
    # Remove USFM paragraph, poetry, character, and formatting markers while
    # retaining the words between them.
    value = re.sub(r"\\[a-z0-9]+\*?", " ", value, flags=re.IGNORECASE)
    value = re.sub(r"\|[^\\\s]+", "", value)
    value = re.sub(r"\s+", " ", value).strip()
    return unicodedata.normalize("NFC", value)


def parse_usfm(source: str) -> dict[int, list[tuple[int, int, str, str | None, bool]]]:
    """Keep source section headings and paragraph boundaries beside each verse.

    A heading or paragraph marker between two verse markers applies to the
    following verse. It is metadata and must not be appended to the preceding
    verse's text.
    """
    source = source.removeprefix("\ufeff").replace("\r\n", "\n").replace("\r", "\n")
    chapter_markers = list(CHAPTER_RE.finditer(source))
    parsed: dict[int, list[tuple[int, int, str, str | None, bool]]] = {}

    def metadata_before(value: str) -> tuple[str | None, bool]:
        headings = [
            strip_usfm(match.group(1))
            for match in SECTION_RE.finditer(value)
        ]
        heading = next((item for item in reversed(headings) if item), None)
        paragraph_start = PARAGRAPH_RE.search(value) is not None
        return heading, paragraph_start

    for index, marker in enumerate(chapter_markers):
        chapter = int(marker.group(1))
        start = marker.end()
        end = (
            chapter_markers[index + 1].start()
            if index + 1 < len(chapter_markers)
            else len(source)
        )
        body = source[start:end]
        verse_markers = list(VERSE_RE.finditer(body))
        verses: list[tuple[int, int, str, str | None, bool]] = []
        if not verse_markers:
            continue

        pending_heading, pending_paragraph = metadata_before(
            body[:verse_markers[0].start()]
        )

        for verse_index, verse_marker in enumerate(verse_markers):
            text_start = verse_marker.end()
            text_end = (
                verse_markers[verse_index + 1].start()
                if verse_index + 1 < len(verse_markers)
                else len(body)
            )
            raw_segment = body[text_start:text_end]
            # Heading lines are layout metadata, not biblical verse text.
            text_source = SECTION_RE.sub(" ", raw_segment)
            text = strip_usfm(text_source)
            if not text:
                # An empty verse is not replaced by invented content.
                next_heading, next_paragraph = metadata_before(raw_segment)
                pending_heading = next_heading
                pending_paragraph = next_paragraph or next_heading is not None
                continue

            verse_start = int(verse_marker.group(1))
            verse_end = int(verse_marker.group(2) or verse_marker.group(1))
            verses.append((
                verse_start,
                verse_end,
                text,
                pending_heading,
                pending_paragraph or pending_heading is not None,
            ))

            # Only the first verse after a heading carries sectionTitle.
            # Metadata found after this verse is pending for the next verse.
            next_heading, next_paragraph = metadata_before(raw_segment)
            pending_heading = next_heading
            pending_paragraph = next_paragraph or next_heading is not None

        if verses:
            if chapter in parsed:
                raise ValueError(f"Duplicate chapter marker: {chapter}")
            parsed[chapter] = verses

    if not parsed:
        raise ValueError("USFM work contains no readable verses.")
    return parsed


def dart_string(value: str) -> str:
    # JSON string escaping is compatible with Dart strings; escape '$' to
    # prevent accidental Dart interpolation in generated source.
    return json.dumps(value, ensure_ascii=False).replace("$", r"\$")


def expected_canon() -> list[tuple[str, int]]:
    canon_path = ROOT / "lib/data/bible_canon.dart"
    entries: list[tuple[str, int]] = []
    pattern = re.compile(r"BibleBook\(id:\s*'([^']+)'.*?chapters:\s*(\d+)")
    for line in canon_path.read_text(encoding="utf-8").splitlines():
        match = pattern.search(line)
        if match:
            entries.append((match.group(1), int(match.group(2))))
    if len(entries) != 73:
        raise ValueError(f"Expected 73 canonical books in bible_canon.dart; found {len(entries)}.")
    if len({book_id for book_id, _ in entries}) != 73:
        raise ValueError("The canonical book IDs are not unique.")
    return entries


def main() -> None:
    source_bytes = SOURCE.read_bytes()
    digest = hashlib.sha256(source_bytes).hexdigest()
    if len(source_bytes) != EXPECTED_SIZE or digest != EXPECTED_SHA256:
        raise SystemExit(
            "The eBible source package failed its custody check: "
            f"size={len(source_bytes)}, sha256={digest}."
        )

    canonical = expected_canon()
    canonical_ids = {book_id for book_id, _ in canonical}
    if len(SOURCE_TO_BOOK_ID) != 73 or set(SOURCE_TO_BOOK_ID.values()) != canonical_ids:
        raise SystemExit("The USFM-to-Catholic-canon mapping does not match all 73 app books.")

    by_book: dict[str, dict[int, list[tuple[int, int, str, str | None, bool]]]] = {
        book_id: {} for book_id in canonical_ids
    }
    selected_codes: set[str] = set()

    with zipfile.ZipFile(SOURCE) as archive:
        if archive.testzip() is not None:
            raise SystemExit("The eBible ZIP archive failed its CRC check.")
        works = sorted(name for name in archive.namelist() if name.endswith(".usfm"))
        if len(works) != EXPECTED_WORKS:
            raise SystemExit(f"Expected {EXPECTED_WORKS} USFM works; found {len(works)}.")

        for filename in works:
            match = re.match(r"^\d+-([A-Z0-9]{3})porbrbsl\.usfm$", Path(filename).name)
            if not match:
                raise SystemExit(f"Unexpected eBible USFM filename: {filename}")
            source_code = match.group(1)
            book_id = SOURCE_TO_BOOK_ID.get(source_code)
            if book_id is None:
                continue
            if source_code in selected_codes:
                raise SystemExit(f"Duplicate source work for {source_code}.")
            selected_codes.add(source_code)
            text = archive.read(filename).decode("utf-8")
            chapters = parse_usfm(text)

            for source_chapter, verses in chapters.items():
                target_chapter = source_chapter
                if source_code == "MAL" and source_chapter == 4:
                    # The Catholic three-chapter division numbers Mal 4:1-6
                    # as Mal 3:19-24.
                    target_chapter = 3
                    verses = [
                        (start + 18, end + 18, body, section_title, paragraph_start)
                        for start, end, body, section_title, paragraph_start in verses
                    ]
                if target_chapter in by_book[book_id]:
                    if source_code == "MAL" and source_chapter == 4:
                        # Chapter 4 follows chapter 3 in the Catholic three-chapter
                        # numbering. Append Mal 4:1-6 as Mal 3:19-24.
                        by_book[book_id][target_chapter].extend(verses)
                        by_book[book_id][target_chapter].sort(key=lambda verse: verse[0])
                        continue
                    raise SystemExit(f"Duplicate chapter {book_id}:{target_chapter}.")
                by_book[book_id][target_chapter] = verses

    if len(selected_codes) != 73:
        raise SystemExit(f"Expected 73 selected canonical works; found {len(selected_codes)}.")

    for book_id, chapter_count in canonical:
        actual = sorted(by_book[book_id])
        expected = list(range(1, chapter_count + 1))
        if actual != expected:
            missing = sorted(set(expected) - set(actual))
            extra = sorted(set(actual) - set(expected))
            raise SystemExit(
                f"Incomplete chapter coverage for {book_id}: "
                f"missing={missing}, extra={extra}."
            )
        for chapter, verses in by_book[book_id].items():
            previous_end = 0
            for start, end, body, section_title, paragraph_start in verses:
                if start <= previous_end or end < start or not body.strip():
                    raise SystemExit(f"Invalid verse sequence in {book_id}:{chapter}:{start}.")
                previous_end = end

    lines = [
        "// GENERATED FILE — DO NOT EDIT.",
        "// Run: python3 scripts/generate_bible_text.py",
        f"// Source: {SOURCE_URL}",
        f"// Source details and status: {SOURCE_DETAILS}",
        f"// Revision: 2026-08-19 | SHA-256: {digest}",
        "import '../models/models.dart';",
        "",
        "/// Complete 73-book Catholic canon, generated from the pinned BPM USFM source.",
        "/// The eBible.org source is public domain and identifies this translation as a draft under revision.",
        "const List<BibleChapter> bibleChapters = [",
    ]

    chapter_total = 0
    verse_total = 0
    for book_id, chapter_count in canonical:
        lines.append(f"  // {book_id}: {chapter_count} chapters.")
        for chapter in range(1, chapter_count + 1):
            lines.extend([
                "  BibleChapter(",
                f"    bookId: '{book_id}',",
                f"    chapter: {chapter},",
                "    verses: [",
            ])
            for start, end, body, section_title, paragraph_start in by_book[book_id][chapter]:
                named = []
                if end != start:
                    named.append(f"endNumber: {end}")
                if section_title is not None:
                    named.append(f"sectionTitle: {dart_string(section_title)}")
                if paragraph_start:
                    named.append("paragraphStart: true")
                suffix = f", {', '.join(named)}" if named else ""
                lines.append(f"      BibleVerse({start}, {dart_string(body)}{suffix}),")
                verse_total += 1
            lines.extend(["    ],", "  ),"])
            chapter_total += 1
    lines.append("];")
    OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    OUTPUT.write_text("\n".join(lines) + "\n", encoding="utf-8")

    print(json.dumps({
        "source": SOURCE_URL,
        "source_revision": "2026-08-19",
        "source_sha256": digest,
        "books": len(canonical),
        "chapters": chapter_total,
        "verse_text_units": verse_total,
        "output_bytes": OUTPUT.stat().st_size,
        "translation_status": "public domain; draft under active revision",
    }, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
