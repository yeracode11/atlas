import 'package:flutter/material.dart';

import '../../data/models.dart';
import '../../theme/atlas_colors.dart';
import '../../theme/atlas_text.dart';

/// Горизонтальный ряд фильтров по категориям. `null` — «Все».
class CategoryChips extends StatelessWidget {
  const CategoryChips({
    super.key,
    required this.selected,
    required this.onSelected,
    this.onMap = false,
  });

  final PlaceCategory? selected;
  final ValueChanged<PlaceCategory?> onSelected;

  /// Поверх карты невыбранные фильтры белые и без рамки.
  final bool onMap;

  @override
  Widget build(BuildContext context) {
    const categories = PlaceCategory.values;
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsetsDirectional.symmetric(horizontal: onMap ? 16 : 20),
        itemCount: categories.length + 1,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = index == 0 ? null : categories[index - 1];
          return _Chip(
            label: category?.label ?? 'Все',
            selected: selected == category,
            onMap: onMap,
            onTap: () => onSelected(category),
          );
        },
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.selected,
    required this.onMap,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool onMap;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color background;
    final BorderSide side;
    if (selected) {
      background = AtlasColors.ink;
      side = BorderSide.none;
    } else if (onMap) {
      background = AtlasColors.surface;
      side = BorderSide.none;
    } else {
      background = Colors.transparent;
      side = const BorderSide(color: AtlasColors.chipBorder);
    }

    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: background,
        shape: StadiumBorder(side: side),
        clipBehavior: Clip.antiAlias,
        elevation: onMap && !selected ? 1 : 0,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 18),
            child: Center(
              widthFactor: 1,
              child: Text(
                label,
                style: AtlasText.label.copyWith(
                  color: selected ? AtlasColors.onInk : AtlasColors.ink,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
