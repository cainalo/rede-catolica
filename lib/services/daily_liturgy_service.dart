import 'dart:convert';

import 'package:http/http.dart' as http;

/// Referência litúrgica publicada para uma leitura da Missa.
class DailyReading {
  const DailyReading({required this.label, required this.reference});

  final String label;
  final String reference;
}

/// Metadados da liturgia diária. Os textos integrais permanecem no
/// lecionário oficial da CNBB; aqui são exibidos apenas título e referências.
class DailyLiturgy {
  const DailyLiturgy({
    required this.date,
    required this.celebration,
    required this.color,
    required this.readings,
  });

  final String date;
  final String celebration;
  final String color;
  final List<DailyReading> readings;

  factory DailyLiturgy.fromJson(Map<String, dynamic> json) {
    final rawReadings = json['leituras'];
    final readings = <DailyReading>[];
    if (rawReadings is Map) {
      const categories = <String, String>{
        'primeiraLeitura': '1ª leitura',
        'salmo': 'Salmo',
        'segundaLeitura': '2ª leitura',
        'evangelho': 'Evangelho',
      };
      for (final entry in categories.entries) {
        final raw = rawReadings[entry.key];
        final items = raw is List ? raw : raw == null ? const [] : [raw];
        for (final item in items) {
          if (item is! Map) continue;
          final reference = item['referencia']?.toString().trim() ?? '';
          if (reference.isEmpty) continue;
          readings.add(DailyReading(label: entry.value, reference: reference));
        }
      }
    }

    return DailyLiturgy(
      date: json['data']?.toString() ?? '',
      celebration: json['liturgia']?.toString() ?? 'Liturgia do dia',
      color: json['cor']?.toString() ?? '',
      readings: List.unmodifiable(readings),
    );
  }
}

/// Consulta referências da liturgia diária por data.
/// O serviço é comunitário e independente; para o texto litúrgico integral,
/// o aplicativo sempre oferece o lecionário oficial das Edições CNBB.
class DailyLiturgyService {
  DailyLiturgyService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<DailyLiturgy> fetchFor(DateTime date) async {
    final uri = Uri.https(
      'liturgia.up.railway.app',
      '/v2/',
      {
        'dia': date.day.toString(),
        'mes': date.month.toString(),
        'ano': date.year.toString(),
      },
    );
    final response = await _client
        .get(uri, headers: const {'Accept': 'application/json'})
        .timeout(const Duration(seconds: 12));

    if (response.statusCode != 200) {
      throw Exception('Não foi possível carregar a liturgia (${response.statusCode}).');
    }

    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! Map) {
      throw const FormatException('Resposta litúrgica inválida.');
    }
    return DailyLiturgy.fromJson(Map<String, dynamic>.from(decoded));
  }

  void close() => _client.close();
}
