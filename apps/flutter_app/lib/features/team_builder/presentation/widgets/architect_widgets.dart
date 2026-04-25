import 'package:flutter/material.dart';
import 'package:ui_components/ui_components.dart';

class SpStatSlider extends StatefulWidget {
  const SpStatSlider({
    super.key,
    required this.statLabel,
    required this.currentSp,
    required this.onChanged,
  });

  final String statLabel;
  final int currentSp;
  final ValueChanged<int> onChanged;

  @override
  State<SpStatSlider> createState() => _SpStatSliderState();
}

class _SpStatSliderState extends State<SpStatSlider> {
  @override
  Widget build(BuildContext context) {
    final colors = context.championsColors;
    final textTheme = context.textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          // Stat Label
          SizedBox(
            width: 36,
            child: Text(
              widget.statLabel,
              style: textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          
          // Slider
          Expanded(
            child: SliderTheme(
              data: SliderThemeData(
                trackHeight: 6,
                activeTrackColor: widget.currentSp > 0 ? colors.primary : colors.surfaceElevated,
                inactiveTrackColor: colors.surfaceElevated,
                thumbColor: Colors.transparent, // Hiding thumb to look like a progress bar, or keep it small
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 0),
                overlayShape: const RoundSliderOverlayShape(overlayRadius: 0),
              ),
              child: Slider(
                value: widget.currentSp.toDouble(),
                max: 32,
                min: 0,
                divisions: 32,
                onChanged: (val) {
                  widget.onChanged(val.toInt());
                },
              ),
            ),
          ),
          
          // Value Box
          Container(
            width: 44,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              border: Border.all(color: colors.border),
              borderRadius: ChampionsRadii.sm,
            ),
            child: Text(
              '${widget.currentSp}',
              style: textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}

class MoveSlotCard extends StatelessWidget {
  const MoveSlotCard({
    super.key,
    required this.moveName,
    required this.type,
    required this.category,
    required this.onTap,
  });

  final String moveName;
  final String type;
  final String category; // physical, special, status
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.championsColors;
    final textTheme = context.textTheme;
    
    // Pegar a cor real baseada no nome do tipo
    final typeColor = PokemonTypeColors.getColor(type);

    return Padding(
      padding: const EdgeInsets.only(bottom: ChampionsSpacing.xs),
      child: InkWell(
        onTap: onTap,
        borderRadius: ChampionsRadii.md,
        child: Container(
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: ChampionsRadii.md,
            border: Border.all(color: colors.border),
            boxShadow: [
              BoxShadow(
                color: colors.textMain.withValues(alpha: 0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              // Left color indicator
              Container(
                width: 6,
                height: 64, // Altura fixa para o card ficar bonitinho
                decoration: BoxDecoration(
                  color: typeColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: ChampionsRadii.mdRadius,
                    bottomLeft: ChampionsRadii.mdRadius,
                  ),
                ),
              ),
              const SizedBox(width: ChampionsSpacing.md),
              
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      moveName,
                      style: textTheme.labelLarge?.copyWith(fontSize: 16),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        ChampionsTypeBadge(
                          type: type,
                          isLightVariant: true,
                          icon: LucideIcons.star,
                        ),
                        const SizedBox(width: 8),
                        Row(
                          children: [
                            Icon(LucideIcons.swords, size: 12, color: colors.textMuted),
                            const SizedBox(width: 4),
                            Text(
                              category.toUpperCase(),
                              style: textTheme.labelSmall?.copyWith(color: colors.textMuted),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              // Edit Icon
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: ChampionsSpacing.md),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: colors.background,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(LucideIcons.pencil, size: 16, color: colors.textMuted),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
