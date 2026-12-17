import 'package:flutter_test/flutter_test.dart';
import 'package:rede_catolica/data/study_visuals.dart';

void main() {
  test('cada galeria varia as obras entre os primeiros cinco slides', () {
    for (final lessonId in [
      'm-credo-l1',
      'm-mandamentos-l1',
      'm-maria-l1',
      'm-sacramentos-batismo',
      'm-historia-apostolica',
    ]) {
      final images = List.generate(
        5,
        (index) => studyVisualFor(lessonId, index).url,
      );
      expect(images.toSet(), hasLength(5), reason: lessonId);
    }
  });

  test('todas as imagens possuem crédito e origem', () {
    for (final lessonId in [
      'm-credo-l1',
      'm-mandamentos-l1',
      'm-maria-l1',
      'm-sacramentos-batismo',
      'm-historia-apostolica',
    ]) {
      for (var index = 0; index < 5; index++) {
        final image = studyVisualFor(lessonId, index);
        expect(image.caption, isNotEmpty);
        expect(image.sourceUrl, startsWith('https://commons.wikimedia.org/'));
      }
    }
  });
}
