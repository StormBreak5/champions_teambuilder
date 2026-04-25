import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(
    // ProviderScope é o widget raiz do Riverpod.
    // Todos os providers da aplicação vivem dentro dele.
    const ProviderScope(
      child: ChampionsApp(),
    ),
  );
}

class ChampionsApp extends StatelessWidget {
  const ChampionsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Champions Team Builder',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A1F3C),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const Scaffold(
        body: Center(
          child: Text(
            'Champions Team Builder',
            style: TextStyle(fontSize: 24),
          ),
        ),
      ),
    );
  }
}
