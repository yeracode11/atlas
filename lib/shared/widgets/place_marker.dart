import 'package:flutter/material.dart';

import '../../data/models.dart';
import '../../theme/atlas_colors.dart';
import '../../theme/atlas_text.dart';

/// Пин места на карте: номер в круге. Выбранный — крупнее и в цвете акцента.
class PlaceMarker extends StatelessWidget {
  const PlaceMarker({
    super.key,
    required this.place,
    this.selected = false,
    this.visited = false,
    this.onTap,
  });

  /// Размер области нажатия (и маркера в MarkerLayer).
  static const double hitSize = 48;

  final Place place;
  final bool selected;
  final bool visited;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final size = selected ? 40.0 : 30.0;
    return Semantics(
      button: onTap != null,
      selected: selected,
      label: '${place.name}${visited ? ', посещено' : ''}',
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            width: size,
            height: size,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: selected ? AtlasColors.accent : AtlasColors.ink,
              border: Border.all(color: AtlasColors.surface, width: 3),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x4016181C),
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              place.numberLabel,
              textScaler: TextScaler.noScaling,
              style: AtlasText.monoSized(
                11,
                color: AtlasColors.onInk,
                letterSpacing: 0,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
