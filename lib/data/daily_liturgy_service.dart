import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

/// Um item de leitura ou oração devolvido pelo serviço da Liturgia Diária.
class DailyLiturgyItem {
  const DailyLiturgyItem({
    this.title = '',
    this.type = '',
    this.reference = '',
    this.text = '',
    this.refrain = '',
  });

  final String title;
  final String type;
  final String reference;
  final String text;
  final String refrain;

  factory DailyLiturgyItem.fromJson(dynamic value) {
    if (value is String) return DailyLiturgyItem(text: value);
    if (value is! Map) return const DailyLiturgyItem();
    String read(List<String> keys) {
      for (final key in keys) {
        final item = value[key];
        if (item != null && item.toString().trim().isNotEmpty) {
          return item.toString();
        }
      }
      return '';
    }
    return DailyLiturgyItem(
      title: read(['titulo', 'título', 'title']),
      type: read(['tipo', 'type']),
      reference: read(['referencia', 'referência', 'reference']),
      text: read(['texto', 'text']),
      refrain: read(['refrao', 'refrão', 'refrain']),
    );
  }
}

/// Conteúdo integral da celebração do dia: leituras, orações e antífonas.
class DailyLiturgy {
  const DailyLiturgy({
    required this.date,
    required this.title,
    required this.color,
    required this.readings,
    required this.prayers,
    required this.prayerExtras,
    required this.antiphons,
    this.fromCache = false,
  });

  final String date;
  final String title;
  final String color;
  final Map<String, List<DailyLiturgyItem>> readings;
  final Map<String, String> prayers;
  final List<DailyLiturgyItem> prayerExtras;
  final Map<String, String> antiphons;
  final bool fromCache;

  factory DailyLiturgy.fromJson(
    Map<String, dynamic> json, {
    bool fromCache = false,
  }) {
    final rawReadings = _map(json['leituras']);
    final rawPrayers = _map(json['oracoes']);
    final rawAntiphons = _map(json['antifonas']);

    return DailyLiturgy(
      date: _string(json['data']),
      title: _string(json['liturgia']),
      color: _string(json['cor']),
      readings: {
        'primeiraLeitura': _items(rawReadings['primeiraLeitura']),
        'salmo': _items(rawReadings['salmo']),
        'segundaLeitura': _items(rawReadings['segundaLeitura']),
        'evangelho': _items(rawReadings['evangelho']),
        'extras': _items(rawReadings['extras']),
      },
      prayers: {
        'coleta': _string(rawPrayers['coleta']),
        'oferendas': _string(rawPrayers['oferendas']),
        'comunhao': _string(rawPrayers['comunhao']),
      },
      prayerExtras: _items(rawPrayers['extras']),
      antiphons: {
        'entrada': _string(rawAntiphons['entrada']),
        'comunhao': _string(rawAntiphons['comunhao']),
      },
      fromCache: fromCache,
    );
  }

  static Map<String, dynamic> _map(dynamic value) =>
      value is Map<String, dynamic> ? value : <String, dynamic>{};

  static String _string(dynamic value) =>
      value == null ? '' : value.toString().trim();

  static List<DailyLiturgyItem> _items(dynamic value) {
    if (value == null) return const [];
    final values = value is List ? value : [value];
    return values
        .map(DailyLiturgyItem.fromJson)
        .where((item) =>
            item.title.isNotEmpty ||
            item.reference.isNotEmpty ||
            item.text.isNotEmpty)
        .toList(growable: false);
  }
}

/// Consulta a liturgia por data e mantém em cache os dias já consultados.
///
/// O texto integral é carregado da API quando necessário; o app não distribui
/// cópias locais de textos litúrgicos de terceiros.
class DailyLiturgyService {
  DailyLiturgyService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  static const _baseUrl = 'https://liturgia.up.railway.app/v2/';
  static const _cachePrefix = 'daily_liturgy_v2_';

  void close() => _client.close();

  Future<DailyLiturgy> forDate(DateTime date) async {
    final day = DateTime(date.year, date.month, date.day);
    final key = '$_cachePrefix${day.year}-${_two(day.month)}-${_two(day.day)}';
    final prefs = await SharedPreferences.getInstance();
    final cachedJson = prefs.getString(key);

    final uri = Uri.parse(_baseUrl).replace(queryParameters: {
      'dia': _two(day.day),
      'mes': _two(day.month),
      'ano': day.year.toString(),
    });

    try {
      final response = await _client
          .get(uri, headers: const {'Accept': 'application/json'})
          .timeout(const Duration(seconds: 18));

      if (response.statusCode == 404) {
        if (cachedJson != null) {
          final cached = jsonDecode(cachedJson);
          if (cached is Map<String, dynamic>) {
            return DailyLiturgy.fromJson(cached, fromCache: true);
          }
        }
        throw DailyLiturgyNotFoundException(day);
      }
      if (response.statusCode != 200) {
        throw DailyLiturgyException(
          'O serviço respondeu com o código ${response.statusCode}.',
        );
      }

      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map<String, dynamic> ||
          decoded['leituras'] is! Map ||
          decoded['liturgia'] == null) {
        throw const DailyLiturgyException(
          'A resposta recebida não contém uma liturgia válida.',
        );
      }

      await prefs.setString(key, jsonEncode(decoded));
      return DailyLiturgy.fromJson(decoded);
    } on DailyLiturgyNotFoundException {
      rethrow;
    } catch (error) {
      if (cachedJson != null) {
        final cached = jsonDecode(cachedJson);
        if (cached is Map<String, dynamic>) {
          return DailyLiturgy.fromJson(cached, fromCache: true);
        }
      }
      if (error is DailyLiturgyException) rethrow;
      throw DailyLiturgyException(
        'Não foi possível consultar a liturgia. Verifique a conexão e tente novamente.',
      );
    }
  }

  static String _two(int value) => value.toString().padLeft(2, '0');
}

class DailyLiturgyException implements Exception {
  const DailyLiturgyException(this.message);
  final String message;

  @override
  String toString() => message;
}

class DailyLiturgyNotFoundException extends DailyLiturgyException {
  DailyLiturgyNotFoundException(DateTime date)
      : super('A liturgia completa de ${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year} ainda não está disponível na fonte consultada.');
}
