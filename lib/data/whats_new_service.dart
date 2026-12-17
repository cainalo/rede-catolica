import 'package:shared_preferences/shared_preferences.dart';

/// Versão editorial das novidades explicadas na primeira abertura após
/// instalar uma atualização. Atualize esta identificação a cada release.
class WhatsNewService {
  WhatsNewService._();

  static const String currentVersion = '1.23.0';
  static const String _seenVersionKey = 'app_whats_new_seen_version';

  static Future<bool> shouldShowTour() async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.getString(_seenVersionKey) != currentVersion;
  }

  static Future<void> markTourSeen() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_seenVersionKey, currentVersion);
  }
}
