import 'package:flutter/material.dart';

import 'champions_colors.dart';
import 'champions_typography.dart';

/// Define o ThemeData raiz para o aplicativo, unindo Cores, Tipografia e Extensões.
class ChampionsTheme {
  ChampionsTheme._();

  static ThemeData light() {
    final colors = ChampionsColors.light();
    return _buildTheme(Brightness.light, colors);
  }

  static ThemeData dark() {
    final colors = ChampionsColors.dark();
    return _buildTheme(Brightness.dark, colors);
  }

  static ThemeData _buildTheme(Brightness brightness, ChampionsColors colors) {
    final textTheme = ChampionsTypography.getTextTheme(brightness: brightness);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: colors.background,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: colors.primary,
        onPrimary: colors.onPrimary,
        secondary: colors.secondary,
        onSecondary: colors.onSecondary,
        error: colors.secondary, // Usando secondary/vermelho para erros também
        onError: colors.onSecondary,
        surface: colors.surface,
        onSurface: colors.textMain,
      ),
      textTheme: textTheme,
      extensions: [colors],
      
      // Override de estilos nativos caso alguém use widgets nativos do Flutter
      appBarTheme: AppBarTheme(
        backgroundColor: colors.surface,
        foregroundColor: colors.textMain,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: textTheme.displaySmall?.copyWith(color: colors.textMain),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: colors.surface,
        selectedItemColor: colors.primary,
        unselectedItemColor: colors.textMuted,
      ),
    );
  }
}

/// Helper para acessar as extensões via BuildContext de forma idiomática.
extension ChampionsThemeContext on BuildContext {
  ChampionsColors get championsColors =>
      Theme.of(this).extension<ChampionsColors>()!;
  
  TextTheme get textTheme => Theme.of(this).textTheme;
}
