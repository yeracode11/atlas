import 'package:flutter/material.dart';

import '../../app/navigation.dart';
import '../../app/scopes.dart';
import '../../data/places.dart';
import '../../shared/ru_plural.dart';
import '../../shared/widgets/passport_stamp.dart';
import '../../shared/widgets/round_icon_button.dart';
import '../../shared/widgets/section_header.dart';
import '../../theme/atlas_colors.dart';
import '../../theme/atlas_text.dart';
import '../explore/widgets/place_tile.dart';
import 'widgets/fact_grid.dart';
import 'widgets/place_mini_map.dart';
import 'widgets/spot_list.dart';

/// Карточка места: описание, мини-карта, факты, что посмотреть, отметка.
class PlaceScreen extends StatefulWidget {
  const PlaceScreen({
    super.key,
    required this.placeId,
    this.clock = DateTime.now,
  });

  final String placeId;

  /// Источник времени для даты штампа (подменяется в тестах).
  final DateTime Function() clock;

  @override
  State<PlaceScreen> createState() => _PlaceScreenState();
}

class _PlaceScreenState extends State<PlaceScreen> {
  bool _saved = false;

  void _toggleVisit() {
    final place = placeById(widget.placeId);
    final store = ProgressScope.read(context);
    final messenger = ScaffoldMessenger.of(context);
    store.toggleVisit(place.id, at: widget.clock());
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            store.isVisited(place.id)
                ? 'Штамп «${place.code}» добавлен в «Мои места»'
                : 'Отметка снята',
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final place = placeById(widget.placeId);
    final store = ProgressScope.of(context);
    final visitedAt = store.visitedAt(place.id);
    final nativeName = place.nativeName;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 40),
          children: [
            Row(
              children: [
                RoundIconButton(
                  icon: Icons.arrow_back,
                  tooltip: 'Назад',
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
                const Spacer(),
                RoundIconButton(
                  icon: _saved ? Icons.bookmark : Icons.bookmark_border,
                  tooltip: _saved ? 'Убрать из сохранённых' : 'Сохранить место',
                  onPressed: () => setState(() => _saved = !_saved),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                CategoryPill(
                  label: place.category.label,
                  background: AtlasColors.surface,
                ),
                const Spacer(),
                Text(
                  'МЕСТО ${place.numberLabel} ИЗ '
                  '${places.length.toString().padLeft(2, '0')}',
                  style: AtlasText.mono,
                ),
              ],
            ),
            const SizedBox(height: 12),
            ExcludeSemantics(
              child: Wrap(
                crossAxisAlignment: WrapCrossAlignment.end,
                spacing: 6,
                children: [
                  Text(
                    place.heroValue,
                    textScaler: TextScaler.noScaling,
                    style: AtlasText.display(
                      96,
                      weight: FontWeight.w700,
                      letterSpacing: -6,
                      lineHeight: 96,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Text(
                      place.heroUnit,
                      style: AtlasText.monoSized(14, letterSpacing: 0),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Semantics(
              header: true,
              child: Text.rich(
                TextSpan(
                  text: place.name,
                  style: AtlasText.display(
                    32,
                    letterSpacing: -1,
                    lineHeight: 38,
                  ),
                  children: [
                    if (nativeName != null)
                      TextSpan(
                        text: '  $nativeName',
                        style: AtlasText.display(
                          18,
                          weight: FontWeight.w500,
                          color: AtlasColors.faint,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(place.description, style: AtlasText.body),
            const SizedBox(height: 24),
            PlaceMiniMap(
              place: place,
              onOpen: () => showPlaceOnMap(context, place.id),
            ),
            const SizedBox(height: 20),
            FactGrid(facts: place.facts),
            const SizedBox(height: 32),
            SectionHeader(
              title: 'Что посмотреть',
              trailing: '${place.spots.length} '
                  '${pluralRu(place.spots.length, 'точка', 'точки', 'точек')}',
            ),
            const SizedBox(height: 12),
            SpotList(spots: place.spots),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AtlasColors.ink,
                borderRadius: BorderRadius.circular(22),
              ),
              child: MergeSemantics(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ЗНАЕТЕ ЛИ ВЫ',
                      style: AtlasText.monoSized(
                        12,
                        color: AtlasColors.onInkFaint,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      place.didYouKnow,
                      style: AtlasText.display(
                        17,
                        weight: FontWeight.w500,
                        color: AtlasColors.onInk,
                        lineHeight: 24,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            if (visitedAt == null)
              FilledButton(
                onPressed: _toggleVisit,
                style: FilledButton.styleFrom(
                  backgroundColor: AtlasColors.accent,
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.check_circle_outline, size: 20),
                    SizedBox(width: 8),
                    Text('Я здесь был'),
                  ],
                ),
              )
            else
              OutlinedButton(
                onPressed: _toggleVisit,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AtlasColors.success,
                  side: const BorderSide(color: AtlasColors.success, width: 1.5),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.check_circle, size: 20),
                    const SizedBox(width: 8),
                    Text('Вы здесь были · ${stampDateLabel(visitedAt)}'),
                  ],
                ),
              ),
            const SizedBox(height: 10),
            Text(
              visitedAt == null
                  ? 'Отметка добавит штамп в «Мои места»'
                  : 'Нажмите ещё раз, чтобы снять отметку',
              textAlign: TextAlign.center,
              style: AtlasText.small,
            ),
          ],
        ),
      ),
    );
  }
}
