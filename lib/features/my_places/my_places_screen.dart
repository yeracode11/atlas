import 'package:flutter/material.dart';

import '../../app/navigation.dart';
import '../../app/scopes.dart';
import '../../data/almaty_quiz.dart';
import '../../data/places.dart';
import '../../shared/ru_plural.dart';
import '../../shared/widgets/passport_stamp.dart';
import '../../shared/widgets/section_header.dart';
import '../../theme/atlas_colors.dart';
import '../../theme/atlas_text.dart';

/// «Мои места»: штампы посещённых мест и статистика.
class MyPlacesScreen extends StatelessWidget {
  const MyPlacesScreen({super.key});

  static const _angles = [-8.0, 6.0, -4.0, 8.0, -6.0, 3.0];
  static const _stampColors = [
    AtlasColors.accent,
    AtlasColors.stampBlue,
    AtlasColors.ink,
  ];

  @override
  Widget build(BuildContext context) {
    final store = ProgressScope.of(context);
    final textScaler = MediaQuery.textScalerOf(context);
    final visited = store.visitedCount;
    final best = store.bestQuizScore;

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
                  'Мои места',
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
                    value: '$visited',
                    label: '${pluralRu(visited, 'место', 'места', 'мест')} '
                        'из ${places.length}',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _StatTile(
                    value: best == null ? '—' : '$best/${almatyQuiz.length}',
                    label: 'квиз',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _StatTile(
                    value: '${store.streakDays}',
                    label: '${pluralRu(store.streakDays, 'день', 'дня', 'дней')}'
                        ' подряд',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          SectionHeader(
            title: 'Штампы',
            trailing: '$visited из ${places.length}',
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 14,
              crossAxisSpacing: 12,
              mainAxisExtent: 98 + textScaler.scale(34),
            ),
            itemCount: places.length,
            itemBuilder: (context, index) {
              final place = places[index];
              final date = store.visitedAt(place.id);
              return Semantics(
                button: true,
                label: date == null
                    ? '${place.name}: ещё не посещено'
                    : '${place.name}: посещено ${stampDateLabel(date)}',
                excludeSemantics: true,
                onTap: () => openPlace(context, place.id),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => openPlace(context, place.id),
                  child: Column(
                    children: [
                      PassportStamp(
                        code: place.code,
                        size: 92,
                        locked: date == null,
                        color: _stampColors[index % _stampColors.length],
                        angleDegrees: _angles[index % _angles.length],
                        bottom: date == null ? null : stampDateLabel(date),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        place.name,
                        maxLines: 2,
                        textAlign: TextAlign.center,
                        style: AtlasText.bodySized(
                          12,
                          color: date == null
                              ? AtlasColors.muted
                              : AtlasColors.ink,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 16),
          Text(
            'Отмечайте места кнопкой «Я здесь был» в карточке места.',
            style: AtlasText.small,
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.value, required this.label});

  final String value;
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
            Text(value, style: AtlasText.display(24, weight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(label, style: AtlasText.small),
          ],
        ),
      ),
    );
  }
}
