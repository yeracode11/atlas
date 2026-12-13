import 'package:flutter/material.dart';

import '../../../data/models.dart';
import '../../../theme/atlas_colors.dart';
import '../../../theme/atlas_text.dart';

/// Горизонтальный ряд фильтров по континентам. `null` — «Все».
class RegionChips extends StatelessWidget {
  const RegionChips({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final Region? selected;
  final ValueChanged<Region?> onSelected;

  @override
  Widget build(BuildContext context) {
    const regions = Region.values;
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsetsDirectional.symmetric(horizontal: 20),
        itemCount: regions.length + 1,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          if (index == 0) {
            return _RegionChip(
              label: 'Все',
              selected: selected == null,
              onTap: () => onSelected(null),
            );
          }
          final region = regions[index - 1];
          return _RegionChip(
            label: region.label,
            selected: selected == region,
            onTap: () => onSelected(region),
          );
        },
      ),
    );
  }
}

class _RegionChip extends StatelessWidget {
  const _RegionChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? AtlasColors.ink : Colors.transparent,
        shape: StadiumBorder(
          side: selected
              ? BorderSide.none
              : const BorderSide(color: AtlasColors.chipBorder),
        ),
        clipBehavior: Clip.antiAlias,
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
