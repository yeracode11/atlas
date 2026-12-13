import 'package:flutter/material.dart';

import '../../../data/models.dart';
import '../../../theme/atlas_colors.dart';
import '../../../theme/atlas_text.dart';
import '../../explore/widgets/place_tile.dart';

/// Карточка выбранного места поверх карты.
class MapPlaceCard extends StatelessWidget {
  const MapPlaceCard({
    super.key,
    required this.place,
    required this.visited,
    required this.onOpen,
    required this.onClose,
  });

  final Place place;
  final bool visited;
  final VoidCallback onOpen;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      liveRegion: true,
      child: Material(
        color: AtlasColors.surface,
        borderRadius: BorderRadius.circular(24),
        elevation: 6,
        shadowColor: const Color(0x3316181C),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(18, 14, 8, 18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CategoryPill(label: place.category.label),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      '${place.numberLabel} · ${place.shortMetric}'
                      '${visited ? ' · посещено' : ''}',
                      style: AtlasText.monoSized(12, letterSpacing: 0),
                    ),
                  ),
                  IconButton(
                    onPressed: onClose,
                    tooltip: 'Скрыть карточку',
                    icon: const Icon(Icons.close, size: 20),
                    color: AtlasColors.muted,
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      place.name,
                      style: AtlasText.display(
                        22,
                        letterSpacing: -0.5,
                        lineHeight: 28,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      place.summary,
                      style: AtlasText.bodySized(
                        14,
                        color: AtlasColors.inkSoft,
                        lineHeight: 20,
                      ),
                    ),
                    const SizedBox(height: 14),
                    FilledButton(
                      onPressed: onOpen,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Подробнее'),
                          SizedBox(width: 8),
                          Icon(Icons.arrow_forward, size: 18),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
