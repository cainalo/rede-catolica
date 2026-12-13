import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Informações de uma versão publicada no lançamento oficial do GitHub.
class AppUpdate {
  const AppUpdate({
    required this.buildNumber,
    required this.apkUrl,
    required this.checksumUrl,
    required this.releaseUrl,
  });

  final int buildNumber;
  final String apkUrl;
  final String checksumUrl;
  final String releaseUrl;
}

/// Verificação e instalação de atualizações Android assinadas pelo projeto.
///
/// O Android consulta o lançamento mais recente no GitHub e instala o APK
/// apenas depois da confirmação explícita do usuário no instalador do sistema.
class AppUpdateService {
  AppUpdateService._();

  static const MethodChannel _channel =
      MethodChannel('br.com.redecatolica/app_update');
  static const String _lastCheckKey = 'app_update_last_check_ms';
  static const Duration _checkInterval = Duration(hours: 6);

  static bool get isSupported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  static Future<AppUpdate?> checkForUpdate({bool force = false}) async {
    if (!isSupported) return null;

    final preferences = await SharedPreferences.getInstance();
    final now = DateTime.now();
    final lastCheck = preferences.getInt(_lastCheckKey);
    if (!force && lastCheck != null) {
      final elapsed = now.difference(
        DateTime.fromMillisecondsSinceEpoch(lastCheck),
      );
      if (elapsed < _checkInterval) return null;
    }

    final payload = await _channel.invokeMapMethod<String, dynamic>(
      'checkForUpdate',
    );
    await preferences.setInt(_lastCheckKey, now.millisecondsSinceEpoch);

    if (payload == null) return null;

    final buildNumber = payload['buildNumber'] as int?;
    final apkUrl = payload['apkUrl'] as String?;
    final checksumUrl = payload['checksumUrl'] as String?;
    final releaseUrl = payload['releaseUrl'] as String?;

    if (buildNumber == null ||
        buildNumber <= 0 ||
        apkUrl == null ||
        checksumUrl == null ||
        releaseUrl == null ||
        !apkUrl.startsWith(
          'https://github.com/cainalo/rede-catolica/releases/download/',
        ) ||
        !checksumUrl.startsWith(
          'https://github.com/cainalo/rede-catolica/releases/download/',
        )) {
      throw const FormatException(
        'Os dados da atualização publicada são inválidos.',
      );
    }

    return AppUpdate(
      buildNumber: buildNumber,
      apkUrl: apkUrl,
      checksumUrl: checksumUrl,
      releaseUrl: releaseUrl,
    );
  }

  /// Baixa, confere o SHA-256 e abre o instalador oficial do Android.
  ///
  /// O retorno pode ser 'permission_required' ou 'installer_opened'.
  static Future<String> downloadAndInstall(AppUpdate update) async {
    if (!isSupported) {
      throw UnsupportedError(
        'A instalação pelo aplicativo está disponível no Android.',
      );
    }

    return await _channel.invokeMethod<String>(
          'downloadAndInstall',
          <String, Object>{
            'apkUrl': update.apkUrl,
            'checksumUrl': update.checksumUrl,
          },
        ) ??
        'unknown';
  }
}
