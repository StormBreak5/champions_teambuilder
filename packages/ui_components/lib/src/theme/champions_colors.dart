import 'package:flutter/material.dart';

/// Define o ThemeExtension para gerir as cores específicas do Champions Team Builder.
/// Mapeia o Design System: Primary, Secondary, Tertiary e Neutral.
class ChampionsColors extends ThemeExtension<ChampionsColors> {
  const ChampionsColors({
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.onSecondary,
    required this.tertiary,
    required this.onTertiary,
    required this.neutral,
    required this.onNeutral,
    required this.surface,
    required this.surfaceElevated,
    required this.background,
    required this.textMain,
    required this.textMuted,
    required this.border,
  });

  /// Fundo Primary (Azul Vibrante: #005EB8)
  final Color primary;
  final Color onPrimary;

  /// Fundo Secondary (Vermelho: #E60012)
  final Color secondary;
  final Color onSecondary;

  /// Fundo Tertiary (Amarelo: #FBD712)
  final Color tertiary;
  final Color onTertiary;

  /// Fundo Neutral (Cinza: #75777E)
  final Color neutral;
  final Color onNeutral;

  /// Cores de fundos e painéis
  final Color surface;
  final Color surfaceElevated;
  final Color background;

  /// Cores de Texto
  final Color textMain;
  final Color textMuted;

  /// Cor de bordas (Outlines e divisores)
  final Color border;

  @override
  ThemeExtension<ChampionsColors> copyWith({
    Color? primary,
    Color? onPrimary,
    Color? secondary,
    Color? onSecondary,
    Color? tertiary,
    Color? onTertiary,
    Color? neutral,
    Color? onNeutral,
    Color? surface,
    Color? surfaceElevated,
    Color? background,
    Color? textMain,
    Color? textMuted,
    Color? border,
  }) {
    return ChampionsColors(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      secondary: secondary ?? this.secondary,
      onSecondary: onSecondary ?? this.onSecondary,
      tertiary: tertiary ?? this.tertiary,
      onTertiary: onTertiary ?? this.onTertiary,
      neutral: neutral ?? this.neutral,
      onNeutral: onNeutral ?? this.onNeutral,
      surface: surface ?? this.surface,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      background: background ?? this.background,
      textMain: textMain ?? this.textMain,
      textMuted: textMuted ?? this.textMuted,
      border: border ?? this.border,
    );
  }

  @override
  ThemeExtension<ChampionsColors> lerp(
    covariant ThemeExtension<ChampionsColors>? other,
    double t,
  ) {
    if (other is! ChampionsColors) return this;
    return ChampionsColors(
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      onSecondary: Color.lerp(onSecondary, other.onSecondary, t)!,
      tertiary: Color.lerp(tertiary, other.tertiary, t)!,
      onTertiary: Color.lerp(onTertiary, other.onTertiary, t)!,
      neutral: Color.lerp(neutral, other.neutral, t)!,
      onNeutral: Color.lerp(onNeutral, other.onNeutral, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      background: Color.lerp(background, other.background, t)!,
      textMain: Color.lerp(textMain, other.textMain, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      border: Color.lerp(border, other.border, t)!,
    );
  }

  // ---- Factories Light e Dark ----

  static const _corePrimary = Color(0xFF005EB8);
  static const _coreSecondary = Color(0xFFE60012);
  static const _coreTertiary = Color(0xFFFBD712);
  static const _coreNeutral = Color(0xFF75777E);

  factory ChampionsColors.light() {
    return const ChampionsColors(
      primary: _corePrimary,
      onPrimary: Colors.white,
      secondary: _coreSecondary,
      onSecondary: Colors.white,
      tertiary: _coreTertiary,
      onTertiary: Colors.black87,
      neutral: _coreNeutral,
      onNeutral: Colors.white,
      surface: Colors.white,
      surfaceElevated: Color(0xFFF5F6F8), // Fundo principal da imagem (cinza claro)
      background: Color(0xFFEBEBEB),
      textMain: Color(0xFF1E2022),
      textMuted: Color(0xFF6B6E73),
      border: Color(0xFFD1D3D6),
    );
  }

  factory ChampionsColors.dark() {
    return const ChampionsColors(
      primary: _corePrimary,
      onPrimary: Colors.white,
      secondary: _coreSecondary,
      onSecondary: Colors.white,
      tertiary: _coreTertiary,
      onTertiary: Colors.black87,
      neutral: _coreNeutral,
      onNeutral: Colors.white,
      surface: Color(0xFF1E1E1E),
      surfaceElevated: Color(0xFF2C2C2C),
      background: Color(0xFF121212),
      textMain: Color(0xFFE4E4E4),
      textMuted: Color(0xFFA0A0A0),
      border: Color(0xFF383838),
    );
  }
}
