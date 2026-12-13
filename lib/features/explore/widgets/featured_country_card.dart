import 'package:flutter/material.dart';

import '../../../data/models.dart';
import '../../../shared/widgets/atlas_progress_bar.dart';
import '../../../shared/widgets/country_flag.dart';
import '../../../theme/atlas_colors.dart';
import '../../../theme/atlas_text.dart';

/// Большая тёмная карточка «Страна недели».
class FeaturedCountryCard extends StatelessWidget {
  const FeaturedCountryCard({
    super.key,
    required this.country,
    required this.opened,
    required this.onTap,
  });

  final Country country;
  final int opened;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final total = country.cardCount;
    return Semantics(
      button: true,
      label: 'Страна недели: ${country.name}. ${country.summary}. '
          'Открыто $opened из $total карточек',
      excludeSemantics: true,
      child: Material(
        color: AtlasColors.ink,
        borderRadius: BorderRadius.circular(24),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 210),
            child: Stack(
              children: [
                PositionedDirectional(
                  end: -14,
                  bottom: -34,
                  child: Text(
                    country.code,
                    textScaler: TextScaler.noScaling,
                    style: AtlasText.display(
                      150,
                      weight: FontWeight.w700,
                      color: AtlasColors.inkRaised,
                      letterSpacing: -8,
                      lineHeight: 150,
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
                              'СТРАНА НЕДЕЛИ',
                              style: AtlasText.monoSized(
                                12,
                                color: AtlasColors.onInkFaint,
                              ),
                            ),
                          ),
                          CountryFlag(code: country.code, width: 36),
                        ],
                      ),
                      const SizedBox(height: 56),
                      Text(
                        country.name,
                        style: AtlasText.display(
                          32,
                          color: AtlasColors.onInk,
                          letterSpacing: -1,
                          lineHeight: 38,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        country.summary,
                        style: AtlasText.bodySized(
                          14,
                          color: AtlasColors.onInkMuted,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: AtlasProgressBar(
                              value: total == 0 ? 0 : opened / total,
                              height: 6,
                              trackColor: AtlasColors.inkTrack,
                              fillColor: AtlasColors.onInk,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            '$opened/$total карточек',
                            style: AtlasText.monoSized(
                              12,
                              color: AtlasColors.onInkMuted,
                              letterSpacing: 0,
                            ),
                          ),
                        ],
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
