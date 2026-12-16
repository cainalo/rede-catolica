import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rede_catolica/data/documents_content.dart';
import 'package:rede_catolica/data/saints_content.dart';
import 'package:rede_catolica/data/saint_profiles.dart';

void main() {
  group('santos', () {
    test('tem santos com ids únicos e inclui novos santos históricos', () {
      expect(saints.length, 40);
      final ids = <String>{};
      for (final saint in saints) {
        expect(ids.add(saint.id), isTrue, reason: saint.id);
      }
    });

    test('cada santo tem festa válida, categoria e biografia', () {
      for (final saint in saints) {
        expect(saint.name, isNotEmpty);
        expect(saint.feastMonth, inInclusiveRange(1, 12),
            reason: saint.id);
        final lastDay =
            DateTime(2026, saint.feastMonth + 1, 0).day;
        expect(saint.feastDay, inInclusiveRange(1, lastDay),
            reason: saint.id);
        expect(saint.category, isNotEmpty);
        expect(saint.years, isNotEmpty);
        expect(saint.bio.length, greaterThanOrEqualTo(5),
            reason: saint.id);
        expect(
          saint.bio.join(' ').length,
          const {'damaso', 'leao-magno', 'basilio'}.contains(saint.id)
              ? greaterThan(1000)
              : greaterThan(1500),
          reason: saint.id,
        );
        expect(saint.sources, isNotEmpty, reason: saint.id);
        if (saint.image != null) {
          expect(saint.image, 'assets/images/santos/${saint.id}.webp');
        }
      }
    });

    test('inclui os santos brasileiros', () {
      final ids = saints.map((s) => s.id).toSet();
      for (final id in ['dulce', 'anchieta', 'paulina', 'frei-galvao', 'damaso', 'leao-magno', 'basilio']) {
        expect(ids, contains(id));
      }
    });

    test('as imagens dos santos existem no diretório', () {
      for (final saint in saints.where((item) => item.image != null)) {
        final file = File(saint.image!);
        expect(file.existsSync(), isTrue, reason: saint.id);
      }
    });


    test('perfis históricos têm extensões diferentes segundo as fontes', () {
      final saintIds = saints.map((item) => item.id).toSet();
      expect(saintProfiles.keys.every(saintIds.contains), isTrue);
      final thomas = saintProfiles['tomas-aquino']!;
      final damasus = saintProfiles['damaso']!;
      expect(thomas.sections.length, greaterThan(damasus.sections.length));
      expect(thomas.works.length, greaterThan(damasus.works.length));
      expect(thomas.sources, isNotEmpty);
      expect(damasus.sources, isNotEmpty);
      expect(saintProfiles['agostinho']!.sections.length, greaterThan(4));
      expect(saintProfiles['teresinha']!.sections.length, greaterThan(4));
    });

    test('os perfis são individuais e apresentam citações com fonte', () {
      final ids = saints.map((item) => item.id).toSet();
      expect(saintProfiles.keys.every(ids.contains), isTrue);
      final thomas = saintProfiles['tomas-aquino']!;
      final damasus = saintProfiles['damaso']!;
      expect(thomas.sections.length, greaterThan(damasus.sections.length));
      expect(thomas.works.length, greaterThan(damasus.works.length));
      expect(thomas.quotes, isNotEmpty);
      expect(saintProfiles['agostinho']!.quotes, isNotEmpty);
      expect(saintProfiles['francisco-assis']!.quotes, isNotEmpty);
      for (final profile in saintProfiles.values) {
        expect(profile.sources, isNotEmpty);
        for (final quote in profile.quotes) {
          expect(quote.text, isNotEmpty);
          expect(quote.source, isNotEmpty);
        }
      }
    });

    test('todos os santos possuem dossiê navegável com capítulos e fontes', () {
      for (final saint in saints) {
        final profile = saintProfileFor(saint);
        expect(profile.sections, isNotEmpty, reason: saint.id);
        expect(profile.sections.every((section) => section.paragraphs.isNotEmpty), isTrue, reason: saint.id);
        expect(profile.sources, isNotEmpty, reason: saint.id);
      }
      expect(saints.map(saintProfileFor).length, 40);
    });

    test('festas conhecidas conferem', () {
      final byId = {for (final s in saints) s.id: s};
      expect(byId['pedro']!.feastDay, 29);
      expect(byId['pedro']!.feastMonth, 6);
      expect(byId['jose']!.feastDay, 19);
      expect(byId['jose']!.feastMonth, 3);
      expect(byId['dulce']!.feastDay, 13);
      expect(byId['dulce']!.feastMonth, 8);
      expect(byId['joao-paulo-ii']!.feastDay, 22);
      expect(byId['joao-paulo-ii']!.feastMonth, 10);
    });
  });

  group('documentos da Igreja', () {
    test('não publica resumos nem excertos como se fossem documentos integrais', () {
      expect(churchDocuments, isEmpty);
    });
  });
}
