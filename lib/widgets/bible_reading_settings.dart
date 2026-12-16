import 'package:flutter/material.dart';

import '../data/store.dart';
import '../theme/app_theme.dart';

/// Preferências persistentes de tipografia e composição da leitura bíblica.
Future<void> showBibleReadingSettings(
  BuildContext context,
  LocalStore store,
) async {
  var fontScale = store.fontScale;
  var fontFamily = store.bibleFontFamily;
  var alignment = store.bibleTextAlignment;

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppTheme.card,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
    ),
    builder: (sheetContext) => StatefulBuilder(
      builder: (context, setSheetState) => Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          18,
          20,
          20 + MediaQuery.of(context).viewInsets.bottom,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 38,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppTheme.border,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Leitura bíblica',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 5),
              Text(
                'A aparência acompanha o tema geral do aplicativo.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  const Expanded(child: Text('Tamanho da letra')),
                  Text(
                    '${(fontScale * 100).round()}%',
                    style: TextStyle(
                      color: AppTheme.accentSoft,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              Slider(
                value: fontScale,
                min: 0.9,
                max: 1.4,
                divisions: 10,
                label: '${(fontScale * 100).round()}%',
                onChanged: (value) {
                  setSheetState(() => fontScale = value);
                  store.setFontScale(value);
                },
              ),
              const SizedBox(height: 14),
              const Text('TIPOGRAFIA'),
              const SizedBox(height: 8),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: 'serif',
                    icon: Icon(Icons.menu_book_rounded),
                    label: Text('Serifada'),
                  ),
                  ButtonSegment(
                    value: 'sans',
                    icon: Icon(Icons.text_fields_rounded),
                    label: Text('Simples'),
                  ),
                ],
                selected: {fontFamily},
                showSelectedIcon: false,
                onSelectionChanged: (value) {
                  setSheetState(() => fontFamily = value.first);
                  store.setBibleFontFamily(value.first);
                },
              ),
              const SizedBox(height: 18),
              const Text('ALINHAMENTO'),
              const SizedBox(height: 8),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: 'justify',
                    icon: Icon(Icons.format_align_justify_rounded),
                    label: Text('Justificado'),
                  ),
                  ButtonSegment(
                    value: 'left',
                    icon: Icon(Icons.format_align_left_rounded),
                    label: Text('À esquerda'),
                  ),
                ],
                selected: {alignment},
                showSelectedIcon: false,
                onSelectionChanged: (value) {
                  setSheetState(() => alignment = value.first);
                  store.setBibleTextAlignment(value.first);
                },
              ),
              const SizedBox(height: 22),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: AppTheme.paper,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppTheme.border),
                ),
                child: Text(
                  'No princípio, Deus criou o céu e a terra. A Palavra ilumina a vida e orienta o caminho de quem a acolhe.',
                  textAlign: alignment == 'justify'
                      ? TextAlign.justify
                      : TextAlign.left,
                  style: TextStyle(
                    color: AppTheme.ink,
                    fontFamily: fontFamily == 'serif' ? 'Georgia' : 'Roboto',
                    fontSize: 15 * fontScale,
                    height: 1.65,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              FilledButton(
                onPressed: () => Navigator.of(sheetContext).pop(),
                child: const Text('Concluir'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
