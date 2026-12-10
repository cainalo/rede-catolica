import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rede_catolica/data/documents_content.dart';
import 'package:rede_catolica/data/saints_content.dart';

void main() {
  group('santos', () {
    test('tem 32 santos com ids únicos', () {
      expect(saints.length, 32);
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
        expect(saint.bio.length, greaterThanOrEqualTo(2),
            reason: saint.id);
        expect(
          saint.bio.join(' ').length,
          greaterThan(300),
          reason: saint.id,
        );
        expect(saint.image, 'assets/images/santos/${saint.id}.webp');
      }
    });

    test('inclui os santos brasileiros', () {
      final ids = saints.map((s) => s.id).toSet();
      for (final id in ['dulce', 'anchieta', 'paulina', 'frei-galvao']) {
        expect(ids, contains(id));
      }
    });

    test('as imagens dos santos existem no diretório', () {
      for (final saint in saints) {
        final file = File('assets/images/santos/${saint.id}.webp');
        expect(file.existsSync(), isTrue, reason: saint.id);
      }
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
    test('tem 10 documentos com ids únicos', () {
      expect(churchDocuments.length, 10);
      final ids = <String>{};
      for (final doc in churchDocuments) {
        expect(ids.add(doc.id), isTrue, reason: doc.id);
      }
    });

    test('cada documento tem resumo e trechos com referência exata', () {
      for (final doc in churchDocuments) {
        expect(doc.title, isNotEmpty);
        expect(doc.year, inInclusiveRange(1891, 2020), reason: doc.id);
        expect(doc.summary.length, greaterThanOrEqualTo(2),
            reason: doc.id);
        expect(doc.summary.every((p) => p.trim().length > 40), isTrue,
            reason: doc.id);
        expect(doc.excerpts, isNotEmpty, reason: doc.id);
        for (final quote in doc.excerpts) {
          expect(quote.text.trim(), isNotEmpty);
          expect(quote.reference.trim(), isNotEmpty);
        }
      }
    });

    test('inclui Catecismo, Vaticano II e encíclicas', () {
      final kinds = churchDocuments.map((d) => d.kind).toSet();
      expect(kinds, containsAll(['Catecismo', 'Concílio Vaticano II', 'Encíclica']));
      final ids = churchDocuments.map((d) => d.id).toSet();
      for (final id in [
        'catecismo',
        'lumen-gentium',
        'sacrosanctum-concilium',
        'dei-verbum',
        'gaudium-et-spes',
        'evangelii-gaudium',
        'laudato-si',
        'rerum-novarum',
      ]) {
        expect(ids, contains(id));
      }
    });
  });
}
