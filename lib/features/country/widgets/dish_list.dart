import 'package:flutter/material.dart';

import '../../../data/models.dart';
import '../../../theme/atlas_colors.dart';
import '../../../theme/atlas_text.dart';

/// Список блюд в одной белой карточке с разделителями.
class DishList extends StatelessWidget {
  const DishList({
    super.key,
    required this.dishes,
    required this.isOpened,
    required this.onTap,
  });

  final List<Dish> dishes;
  final bool Function(int index) isOpened;
  final void Function(int index) onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AtlasColors.surface,
      borderRadius: BorderRadius.circular(22),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (var i = 0; i < dishes.length; i++) ...[
            if (i > 0)
              const Divider(
                height: 1,
                indent: 16,
                endIndent: 16,
                color: AtlasColors.lineSoft,
              ),
            _DishRow(
              dish: dishes[i],
              number: i + 1,
              opened: isOpened(i),
              onTap: () => onTap(i),
            ),
          ],
        ],
      ),
    );
  }
}

class _DishRow extends StatelessWidget {
  const _DishRow({
    required this.dish,
    required this.number,
    required this.opened,
    required this.onTap,
  });

  final Dish dish;
  final int number;
  final bool opened;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '${dish.name}. ${dish.description}',
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 64),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 10, 12, 10),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: opened ? AtlasColors.successBg : AtlasColors.paper,
                    shape: BoxShape.circle,
                  ),
                  child: opened
                      ? const Icon(
                          Icons.check,
                          size: 18,
                          color: AtlasColors.success,
                        )
                      : Text(
                          number.toString().padLeft(2, '0'),
                          style: AtlasText.monoSized(
                            12,
                            color: AtlasColors.ink,
                            letterSpacing: 0,
                          ),
                        ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(dish.name, style: AtlasText.bodyStrong),
                      Text(dish.description, style: AtlasText.small),
                    ],
                  ),
                ),
                const Icon(
                  Icons.chevron_right,
                  size: 20,
                  color: AtlasColors.faint,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
