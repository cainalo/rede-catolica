import 'package:flutter_test/flutter_test.dart';
import 'package:rede_catolica/data/whats_new_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('tour de novidades', () {
    test('é exibido uma vez para cada versão instalada', () async {
      SharedPreferences.setMockInitialValues({});

      expect(await WhatsNewService.shouldShowTour(), isTrue);
      await WhatsNewService.markTourSeen();
      expect(await WhatsNewService.shouldShowTour(), isFalse);

      SharedPreferences.setMockInitialValues({
        'app_whats_new_seen_version': '1.22.0',
      });
      expect(await WhatsNewService.shouldShowTour(), isTrue);
    });
  });
}
