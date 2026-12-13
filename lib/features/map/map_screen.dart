import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../app/app_nav.dart';
import '../../app/navigation.dart';
import '../../app/scopes.dart';
import '../../data/models.dart';
import '../../data/places.dart';
import '../../shared/ru_plural.dart';
import '../../shared/widgets/atlas_tile_layer.dart';
import '../../shared/widgets/category_chips.dart';
import '../../shared/widgets/place_marker.dart';
import '../../shared/widgets/round_icon_button.dart';
import '../../theme/atlas_colors.dart';
import '../../theme/atlas_text.dart';
import 'widgets/map_place_card.dart';

LatLng _pointOf(Place place) => LatLng(place.latitude, place.longitude);

/// Вкладка «Карта»: все места на OpenStreetMap, фильтр по категориям
/// и карточка выбранного места.
class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  static const double _focusZoom = 14;

  /// Отступы, чтобы пины не прятались под фильтрами и карточкой.
  static const EdgeInsets _fitPadding = EdgeInsets.fromLTRB(48, 150, 48, 260);

  final MapController _controller = MapController();
  PlaceCategory? _category;
  String? _selectedId;
  bool _mapReady = false;
  int _handledFocusRequest = 0;
  AppNav? _nav;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final nav = NavScope.read(context);
    if (!identical(nav, _nav)) {
      _nav?.removeListener(_onNavChanged);
      _nav = nav..addListener(_onNavChanged);
      _takeFocusRequest(nav);
    }
  }

  @override
  void dispose() {
    _nav?.removeListener(_onNavChanged);
    _controller.dispose();
    super.dispose();
  }

  /// Забирает запрос «показать на карте», если он новый.
  /// Возвращает true, если выбор поменялся.
  bool _takeFocusRequest(AppNav nav) {
    final id = nav.focusedPlaceId;
    if (id == null || nav.focusRequest == _handledFocusRequest) return false;
    _handledFocusRequest = nav.focusRequest;
    _selectedId = id;
    _category = null;
    return true;
  }

  void _onNavChanged() {
    final nav = _nav;
    if (nav == null || !_takeFocusRequest(nav)) return;
    setState(() {});
    final id = _selectedId;
    if (_mapReady && id != null) _moveTo(placeById(id));
  }

  void _onMapReady() {
    _mapReady = true;
    final id = _selectedId;
    if (id != null) _moveTo(placeById(id));
  }

  void _moveTo(Place place) {
    final zoom = _controller.camera.zoom < _focusZoom
        ? _focusZoom
        : _controller.camera.zoom;
    _controller.move(_pointOf(place), zoom);
  }

  void _zoomBy(double delta) {
    final camera = _controller.camera;
    _controller.move(camera.center, camera.zoom + delta);
  }

  void _fitAll() {
    _controller.fitCamera(
      CameraFit.bounds(bounds: _boundsOf(places), padding: _fitPadding),
    );
  }

  LatLngBounds _boundsOf(List<Place> list) =>
      LatLngBounds.fromPoints([for (final place in list) _pointOf(place)]);

  void _select(Place place) {
    setState(() => _selectedId = place.id);
    _moveTo(place);
  }

  @override
  Widget build(BuildContext context) {
    final store = ProgressScope.of(context);
    final visible = places
        .where((p) => _category == null || p.category == _category)
        .toList();
    final selectedId = _selectedId;
    final selected = selectedId == null ? null : placeById(selectedId);

    return Stack(
      children: [
        Positioned.fill(
          child: FlutterMap(
            mapController: _controller,
            options: MapOptions(
              initialCameraFit: CameraFit.bounds(
                bounds: _boundsOf(places),
                padding: _fitPadding,
              ),
              minZoom: 9,
              maxZoom: 18,
              backgroundColor: AtlasColors.mapBackground,
              onMapReady: _onMapReady,
              onTap: (_, __) => setState(() => _selectedId = null),
            ),
            children: [
              const AtlasTileLayer(),
              MarkerLayer(
                markers: [
                  for (final place in visible)
                    Marker(
                      point: _pointOf(place),
                      width: PlaceMarker.hitSize,
                      height: PlaceMarker.hitSize,
                      child: PlaceMarker(
                        place: place,
                        selected: place.id == selectedId,
                        visited: store.isVisited(place.id),
                        onTap: () => _select(place),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
        SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CategoryChips(
                  selected: _category,
                  onMap: true,
                  onSelected: (category) => setState(() {
                    _category = category;
                    if (selected != null &&
                        category != null &&
                        selected.category != category) {
                      _selectedId = null;
                    }
                  }),
                ),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsetsDirectional.only(start: 16),
                      child: _OsmAttribution(),
                    ),
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 16),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          RoundIconButton(
                            icon: Icons.add,
                            tooltip: 'Приблизить',
                            onPressed: () => _zoomBy(1),
                          ),
                          const SizedBox(height: 8),
                          RoundIconButton(
                            icon: Icons.remove,
                            tooltip: 'Отдалить',
                            onPressed: () => _zoomBy(-1),
                          ),
                          const SizedBox(height: 8),
                          RoundIconButton(
                            icon: Icons.fit_screen_outlined,
                            tooltip: 'Показать все места',
                            onPressed: _fitAll,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        if (selected != null)
          PositionedDirectional(
            start: 12,
            end: 12,
            bottom: 12,
            child: MapPlaceCard(
              place: selected,
              visited: store.isVisited(selected.id),
              onOpen: () => openPlace(context, selected.id),
              onClose: () => setState(() => _selectedId = null),
            ),
          )
        else
          PositionedDirectional(
            start: 12,
            end: 12,
            bottom: 12,
            child: _Hint(count: visible.length),
          ),
      ],
    );
  }
}

class _OsmAttribution extends StatelessWidget {
  const _OsmAttribution();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xD9FFFFFF),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        child: Text(
          '© OpenStreetMap',
          style: AtlasText.bodySized(11, color: AtlasColors.muted),
        ),
      ),
    );
  }
}

class _Hint extends StatelessWidget {
  const _Hint({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: AtlasColors.ink,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Icon(Icons.touch_app_outlined, color: AtlasColors.onInk),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              '$count ${pluralRu(count, 'место', 'места', 'мест')} на карте. '
              'Нажмите на точку, чтобы открыть карточку.',
              style: AtlasText.bodySized(14, color: AtlasColors.onInk),
            ),
          ),
        ],
      ),
    );
  }
}
