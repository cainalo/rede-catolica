import 'dart:convert';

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
class AppUpdateService {
  AppUpdateService._();

  static const MethodChannel _channel =
      MethodChannel('br.com.redecatolica/app_update');
  static const String _lastCheckKey = 'app_update_last_check_ms';
  static const String _cachedUpdateKey = 'app_update_cached_release';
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
      if (elapsed < _checkInterval) {
        final cached = preferences.getString(_cachedUpdateKey);
        if (cached == null) return null;
        final decoded = jsonDecode(cached) as Map<String, dynamic>;
        final cachedUpdate = _parsePayload(decoded);
        final installedBuild =
            await _channel.invokeMethod<int>('getInstalledBuildNumber') ?? 0;
        if (cachedUpdate.buildNumber > installedBuild) {
          return cachedUpdate;
        }
        // A mesma atualização já foi instalada. Descarta o cache e consulta
        // o lançamento atual para evitar oferecer novamente o mesmo APK.
        await preferences.remove(_cachedUpdateKey);
        await preferences.remove(_lastCheckKey);
      }
    }

    final payload = await _channel.invokeMapMethod<String, dynamic>(
      'checkForUpdate',
    );
    await preferences.setInt(_lastCheckKey, now.millisecondsSinceEpoch);

    if (payload == null) {
      await preferences.remove(_cachedUpdateKey);
      return null;
    }

    final update = _parsePayload(payload);
    await preferences.setString(_cachedUpdateKey, jsonEncode(payload));
    return update;
  }

  static AppUpdate _parsePayload(Map<String, dynamic> payload) {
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
  /// O Android pode solicitar a autorização para instalar apps desta fonte.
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
