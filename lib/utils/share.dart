import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

/// Compartilha um trecho ou uma oração.
///
/// Usa o compartilhamento nativo do sistema; na web, quando ele não
/// está disponível, copia o texto para a área de transferência e
/// avisa com uma mensagem.
Future<void> shareText(BuildContext context, String text) async {
  try {
    await SharePlus.instance.share(ShareParams(text: text));
  } catch (_) {
    await Clipboard.setData(ClipboardData(text: text));
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Texto copiado para a área de transferência.'),
        ),
      );
    }
  }
}
