import 'package:flutter/material.dart';

import 'app.dart';
import 'data/store.dart';
import 'immersive_mode.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await applyImmersiveMode();
  final store = await LocalStore.load();
  runApp(RedeCatolicaApp(store: store));
}
