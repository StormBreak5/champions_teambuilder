import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../theme/champions_theme.dart';
import '../../tokens/champions_radii.dart';
import '../../tokens/champions_spacing.dart';

/// Campo de busca padronizado com ícone Lucide.
class ChampionsSearchField extends StatelessWidget {
  const ChampionsSearchField({
    super.key,
    this.controller,
    this.onChanged,
    this.hintText = 'Search',
  });

  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    final colors = context.championsColors;
    final textTheme = context.textTheme;

    return TextField(
      controller: controller,
      onChanged: onChanged,
      style: textTheme.bodyLarge?.copyWith(color: colors.textMain),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: textTheme.bodyLarge?.copyWith(color: colors.textMuted),
        prefixIcon: Icon(
          LucideIcons.search,
          color: colors.textMuted,
          size: 20,
        ),
        filled: true,
        fillColor: colors.surfaceElevated,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: ChampionsSpacing.md,
          vertical: ChampionsSpacing.xs,
        ),
        border: OutlineInputBorder(
          borderRadius: ChampionsRadii.md,
          borderSide: BorderSide(color: colors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: ChampionsRadii.md,
          borderSide: BorderSide(color: colors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: ChampionsRadii.md,
          borderSide: BorderSide(color: colors.primary),
        ),
      ),
    );
  }
}
