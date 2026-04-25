import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_components/ui_components.dart';

import 'core/router/app_router.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    const ProviderScope(
      child: ChampionsApp(),
    ),
  );
}

class ChampionsApp extends ConsumerWidget {
  const ChampionsApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'Champions Team Builder',
      debugShowCheckedModeBanner: false,
      
      // Configuração dual-theme do pacote ui_components
      theme: ChampionsTheme.light(),
      darkTheme: ChampionsTheme.dark(),
      themeMode: ThemeMode.system, // Segue o OS
      
      routerConfig: router,
    );
  }
}
