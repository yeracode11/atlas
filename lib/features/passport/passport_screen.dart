import 'package:flutter/material.dart';

import '../../app/navigation.dart';
import '../../app/scopes.dart';
import '../../data/countries.dart';
import '../../data/models.dart';
import '../../shared/ru_plural.dart';
import '../../shared/widgets/country_flag.dart';
import '../../shared/widgets/passport_stamp.dart';
import '../../shared/widgets/section_header.dart';
import '../../theme/atlas_colors.dart';
import '../../theme/atlas_text.dart';

/// Паспорт путешественника: штампы за квизы и незаконченные страны.
class PassportScreen extends StatelessWidget {
  const PassportScreen({super.key});

  static const _angles = [-10.0, 6.0, -4.0, 8.0, -6.0, 3.0];
  static const _stampColors = [
    AtlasColors.accent,
    AtlasColors.stampBlue,
    AtlasColors.ink,
  ];

  @override
  Widget build(BuildContext context) {
    final store = ProgressScope.of(context);
    final textScaler = MediaQuery.textScalerOf(context);
    final inProgress = countries
        .where((c) => !store.hasStamp(c.code) && store.openedFor(c) > 0)
        .toList();

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 32),
        children: [
          SizedBox(
            height: 44,
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Semantics(
                header: true,
                child: Text(
                  'Паспорт',
                  style: AtlasText.display(28, letterSpacing: -1),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _StatTile(
                    value: store.stampCount,
                    label: pluralRu(
                        store.stampCount, 'штамп', 'штампа', 'штампов'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _StatTile(
                    value: store.openedCount,
                    label: pluralRu(
                        store.openedCount, 'карточка', 'карточки', 'карточек'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _StatTile(
                    value: store.streakDays,
                    label:
                        '${pluralRu(store.streakDays, 'день', 'дня', 'дней')} подряд',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          SectionHeader(
            title: 'Штампы',
            trailing: '${store.stampCount} из ${countries.length}',
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 16,
              crossAxisSpacing: 12,
              mainAxisExtent: 104 + textScaler.scale(20),
            ),
            itemCount: countries.length,
            itemBuilder: (context, index) {
              final country = countries[index];
              final stamp = store.stampFor(country.code);
              return Semantics(
                label: stamp == null
                    ? '${country.name}: штампа пока нет'
                    : '${country.name}: штамп получен, '
                        'результат ${stamp.score} из ${stamp.total}',
                excludeSemantics: true,
                child: Column(
                  children: [
                    PassportStamp(
                      code: country.code,
                      locked: stamp == null,
                      color: _stampColors[index % _stampColors.length],
                      angleDegrees: _angles[index % _angles.length],
                      bottom: stamp == null ? null : stampDateLabel(stamp.date),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      country.name,
                      maxLines: 1,
                      style: AtlasText.bodySized(
                        13,
                        color: stamp == null
                            ? AtlasColors.muted
                            : AtlasColors.ink,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          if (inProgress.isNotEmpty) ...[
            const SizedBox(height: 28),
            const SectionHeader(title: 'Продолжить'),
            const SizedBox(height: 12),
            for (final country in inProgress) ...[
              _ContinueRow(
                country: country,
                opened: store.openedFor(country),
                onTap: () => openCountry(context, country.code),
              ),
              const SizedBox(height: 8),
            ],
          ],
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.value, required this.label});

  final int value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 84),
      padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: AtlasColors.surface,
        borderRadius: BorderRadius.circular(18),
      ),
      child: MergeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$value',
              style: AtlasText.display(26, weight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(label, style: AtlasText.small),
          ],
        ),
      ),
    );
  }
}

class _ContinueRow extends StatelessWidget {
  const _ContinueRow({
    required this.country,
    required this.opened,
    required this.onTap,
  });

  final Country country;
  final int opened;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final status = 'Открыто $opened из ${country.cardCount} карточек';
    return Semantics(
      button: true,
      label: '${country.name}. $status',
      excludeSemantics: true,
      child: Material(
        color: AtlasColors.surface,
        borderRadius: BorderRadius.circular(18),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 64),
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 10, 12, 10),
              child: Row(
                children: [
                  CountryFlag(code: country.code),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(country.name, style: AtlasText.bodyStrong),
                        Text(status, style: AtlasText.small),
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
      ),
    );
  }
}
