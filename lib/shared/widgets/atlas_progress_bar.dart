import 'package:flutter/material.dart';

import '../../theme/atlas_colors.dart';

/// Тонкая полоса прогресса. Декоративная: значение всегда дублируется текстом
/// рядом или в семантике родителя.
class AtlasProgressBar extends StatelessWidget {
  const AtlasProgressBar({
    super.key,
    required this.value,
    this.height = 4,
    this.trackColor = AtlasColors.lineSoft,
    this.fillColor = AtlasColors.ink,
  });

  final double value;
  final double height;
  final Color trackColor;
  final Color fillColor;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(height / 2),
        child: SizedBox(
          height: height,
          child: Stack(
            fit: StackFit.expand,
            children: [
              ColoredBox(color: trackColor),
              FractionallySizedBox(
                alignment: AlignmentDirectional.centerStart,
                widthFactor: value.clamp(0.0, 1.0).toDouble(),
                child: ColoredBox(color: fillColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
