import 'package:flutter/material.dart';

import '../../../data/models.dart';
import '../../../shared/widgets/atlas_progress_bar.dart';
import '../../../shared/widgets/country_flag.dart';
import '../../../theme/atlas_colors.dart';
import '../../../theme/atlas_text.dart';

/// Карточка страны в сетке на главном экране.
class CountryTile extends StatelessWidget {
  const CountryTile({
    super.key,
    required this.country,
    required this.progress,
    required this.onTap,
  });

  final Country country;
  final double progress;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final percent = (progress * 100).round();
    return Semantics(
      button: true,
      label: '${country.name}, ${country.region.label}. Изучено $percent%',
      excludeSemantics: true,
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
                    CountryFlag(code: country.code),
                    const Spacer(),
                    Text(
                      country.code,
                      style: AtlasText.monoSized(12, letterSpacing: 0),
                    ),
                  ],
                ),
                const Spacer(),
                Text(country.name, style: AtlasText.cardTitle),
                const SizedBox(height: 4),
                Text(
                  '${country.region.label} · ${country.cardCount} карт.',
                  style: AtlasText.small,
                ),
                const SizedBox(height: 10),
                AtlasProgressBar(value: progress),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
