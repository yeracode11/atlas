import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../../data/models.dart';
import '../../../shared/widgets/atlas_tile_layer.dart';
import '../../../shared/widgets/place_marker.dart';
import '../../../theme/atlas_colors.dart';
import '../../../theme/atlas_text.dart';

/// Неподвижное превью карты с пином места и кнопкой «Открыть на карте».
class PlaceMiniMap extends StatelessWidget {
  const PlaceMiniMap({super.key, required this.place, required this.onOpen});

  final Place place;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final point = LatLng(place.latitude, place.longitude);
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: SizedBox(
        height: 180,
        child: Stack(
          children: [
            Positioned.fill(
              child: ExcludeSemantics(
                child: FlutterMap(
                  options: MapOptions(
                    initialCenter: point,
                    initialZoom: 13,
                    backgroundColor: AtlasColors.mapBackground,
                    interactionOptions: const InteractionOptions(
                      flags: InteractiveFlag.none,
                    ),
                  ),
                  children: [
                    const AtlasTileLayer(),
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: point,
                          width: PlaceMarker.hitSize,
                          height: PlaceMarker.hitSize,
                          child: PlaceMarker(place: place, selected: true),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            PositionedDirectional(
              start: 12,
              top: 12,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: const Color(0xD9FFFFFF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: Text(
                    place.coordinatesLabel,
                    style: AtlasText.monoSized(
                      11,
                      color: AtlasColors.inkSoft,
                      letterSpacing: 0,
                    ),
                  ),
                ),
              ),
            ),
            PositionedDirectional(
              end: 12,
              bottom: 12,
              child: FilledButton(
                onPressed: onOpen,
                style: FilledButton.styleFrom(
                  minimumSize: const Size(0, 44),
                  padding: const EdgeInsetsDirectional.symmetric(horizontal: 16),
                  textStyle: AtlasText.bodySized(14, weight: FontWeight.w600),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.map_outlined, size: 18),
                    SizedBox(width: 8),
                    Text('Открыть на карте'),
                  ],
                ),
              ),
            ),
            const PositionedDirectional(
              start: 12,
              bottom: 12,
              child: _Attribution(),
            ),
          ],
        ),
      ),
    );
  }
}

class _Attribution extends StatelessWidget {
  const _Attribution();

  @override
  Widget build(BuildContext context) {
    return Text(
      '© OpenStreetMap',
      style: AtlasText.bodySized(10, color: AtlasColors.muted),
    );
  }
}
