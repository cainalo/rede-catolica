import unittest

from generate_bible_text import parse_usfm


class ParseUsfmSectionTests(unittest.TestCase):
    def test_section_heading_is_attached_to_following_verse(self):
        source = r"""\c 1
\s1 A primeira parábola
\p
\v 1 Jesus começou a ensinar.
\v 2 A multidão se reuniu.
\s1 A explicação
\p
\v 3 Ele explicou o sentido.
\v 4 Os discípulos escutaram.
"""
        verses = parse_usfm(source)[1]

        self.assertEqual(verses[0][3], "A primeira parábola")
        self.assertTrue(verses[0][4])
        self.assertEqual(verses[1][3], None)
        self.assertFalse(verses[1][4])
        self.assertEqual(verses[2][3], "A explicação")
        self.assertTrue(verses[2][4])
        self.assertNotIn("A explicação", verses[1][2])

    def test_paragraph_break_is_preserved_without_inventing_a_heading(self):
        source = r"""\c 2
\p
\v 1 Primeiro versículo.
\v 2 Segundo versículo.
\q1
\v 3 Terceiro versículo.
\v 4 Quarto versículo.
"""
        verses = parse_usfm(source)[2]

        self.assertTrue(verses[0][4])
        self.assertFalse(verses[1][4])
        self.assertTrue(verses[2][4])
        self.assertIsNone(verses[2][3])
        self.assertEqual(verses[2][2], "Terceiro versículo.")


if __name__ == "__main__":
    unittest.main()
