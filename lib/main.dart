import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'config/routes/app_router.dart';
import 'core/themes/app_theme.dart';
import 'core/constants/storage_keys.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Local Storage (Hive)
  await Hive.initFlutter();
  await Hive.openBox(StorageKeys.authBox);
  await Hive.openBox(StorageKeys.cacheBox);

  runApp(
    const ProviderScope(
      child: MaruSalliApp(),
    ),
  );
}

class MaruSalliApp extends ConsumerWidget {
  const MaruSalliApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'MaruSalli',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      routerConfig: router,
    );
  }
}
