import 'package:flutter/material.dart';

import '../../../data/models.dart';
import '../../../theme/atlas_colors.dart';
import '../../../theme/atlas_text.dart';

/// Большая тёмная карточка «Место дня».
class FeaturedPlaceCard extends StatelessWidget {
  const FeaturedPlaceCard({
    super.key,
    required this.place,
    required this.onTap,
  });

  final Place place;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Место дня: ${place.name}. ${place.summary}',
      excludeSemantics: true,
      onTap: onTap,
      child: Material(
        color: AtlasColors.ink,
        borderRadius: BorderRadius.circular(24),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 196),
            child: Stack(
              children: [
                PositionedDirectional(
                  end: -10,
                  bottom: -30,
                  child: Text(
                    place.heroValue,
                    textScaler: TextScaler.noScaling,
                    style: AtlasText.display(
                      128,
                      weight: FontWeight.w700,
                      color: AtlasColors.inkRaised,
                      letterSpacing: -8,
                      lineHeight: 128,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'МЕСТО ДНЯ · ${place.category.label.toUpperCase()}',
                              style: AtlasText.monoSized(
                                12,
                                color: AtlasColors.onInkFaint,
                              ),
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward,
                            size: 20,
                            color: AtlasColors.onInk,
                          ),
                        ],
                      ),
                      const SizedBox(height: 64),
                      Text(
                        place.name,
                        style: AtlasText.display(
                          32,
                          color: AtlasColors.onInk,
                          letterSpacing: -1,
                          lineHeight: 38,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${place.summary} · ${place.shortMetric}',
                        style: AtlasText.bodySized(
                          14,
                          color: AtlasColors.onInkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
