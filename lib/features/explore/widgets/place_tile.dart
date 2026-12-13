import 'package:flutter/material.dart';

import '../../../data/models.dart';
import '../../../theme/atlas_colors.dart';
import '../../../theme/atlas_text.dart';

/// Карточка места в сетке на главном экране.
class PlaceTile extends StatelessWidget {
  const PlaceTile({
    super.key,
    required this.place,
    required this.visited,
    required this.onTap,
  });

  final Place place;
  final bool visited;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '${place.name}, ${place.category.label}, ${place.shortMetric}'
          '${visited ? '. Посещено' : ''}',
      excludeSemantics: true,
      onTap: onTap,
      child: Material(
        color: AtlasColors.surface,
        borderRadius: BorderRadius.circular(20),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CategoryPill(label: place.category.label),
                    const Spacer(),
                    if (visited)
                      const Icon(
                        Icons.check_circle_outline,
                        size: 20,
                        color: AtlasColors.success,
                      )
                    else
                      Text(
                        place.numberLabel,
                        style: AtlasText.monoSized(12, letterSpacing: 0),
                      ),
                  ],
                ),
                const Spacer(),
                Text(place.name, style: AtlasText.display(15, lineHeight: 19)),
                const SizedBox(height: 6),
                Text(
                  place.shortMetric,
                  style: AtlasText.monoSized(12, letterSpacing: 0),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CategoryPill extends StatelessWidget {
  const CategoryPill({
    super.key,
    required this.label,
    this.background = AtlasColors.paper,
  });

  final String label;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 24,
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 9),
      alignment: Alignment.center,
      decoration: ShapeDecoration(
        color: background,
        shape: const StadiumBorder(),
      ),
      child: Text(
        label,
        style: AtlasText.bodySized(12, weight: FontWeight.w600),
      ),
    );
  }
}
