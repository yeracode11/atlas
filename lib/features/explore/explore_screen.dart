import 'package:flutter/material.dart';

import '../../app/app_nav.dart';
import '../../app/navigation.dart';
import '../../app/scopes.dart';
import '../../data/models.dart';
import '../../data/places.dart';
import '../../shared/widgets/category_chips.dart';
import '../../shared/widgets/round_icon_button.dart';
import '../../shared/widgets/section_header.dart';
import '../../theme/atlas_colors.dart';
import '../../theme/atlas_text.dart';
import 'widgets/featured_place_card.dart';
import 'widgets/place_tile.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _search = TextEditingController();
  PlaceCategory? _category;
  bool _searching = false;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  String get _query => _search.text.trim().toLowerCase();

  bool get _isFiltering => _category != null || _query.isNotEmpty;

  List<Place> _visiblePlaces(Place featured) {
    final query = _query;
    return places.where((place) {
      if (!_isFiltering && place.id == featured.id) return false;
      if (_category != null && place.category != _category) return false;
      if (query.isNotEmpty && !place.name.toLowerCase().contains(query)) {
        return false;
      }
      return true;
    }).toList();
  }

  void _toggleSearch() {
    setState(() {
      _searching = !_searching;
      if (!_searching) _search.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final store = ProgressScope.of(context);
    final featured = places.firstWhere((place) => place.featured);
    final visible = _visiblePlaces(featured);
    final showFeatured = !_isFiltering;
    final tileExtent = MediaQuery.textScalerOf(context).scale(96) + 44;

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 16),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Header(
                    visited: store.visitedCount,
                    total: places.length,
                    searching: _searching,
                    onToggleSearch: _toggleSearch,
                  ),
                  if (_searching) ...[
                    const SizedBox(height: 12),
                    TextField(
                      controller: _search,
                      autofocus: true,
                      textInputAction: TextInputAction.search,
                      onChanged: (_) => setState(() {}),
                      decoration: const InputDecoration(
                        labelText: 'Найти место',
                        prefixIcon: Icon(Icons.search),
                      ),
                    ),
                  ],
                  const SizedBox(height: 18),
                  Text('43.24° С. Ш. · 76.95° В. Д.', style: AtlasText.mono),
                  const SizedBox(height: 6),
                  Semantics(
                    header: true,
                    child: Text(
                      'Алматы',
                      style: AtlasText.display(
                        40,
                        weight: FontWeight.w700,
                        letterSpacing: -1.5,
                        lineHeight: 44,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: CategoryChips(
              selected: _category,
              onSelected: (category) => setState(() => _category = category),
            ),
          ),
          if (showFeatured)
            SliverPadding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 18, 20, 0),
              sliver: SliverToBoxAdapter(
                child: FeaturedPlaceCard(
                  place: featured,
                  onTap: () => openPlace(context, featured.id),
                ),
              ),
            ),
          SliverPadding(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 20, 8, 4),
            sliver: SliverToBoxAdapter(
              child: Row(
                children: [
                  Expanded(
                    child: SectionHeader(
                      title: showFeatured ? 'Все места' : 'Найдено',
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () =>
                        NavScope.read(context).selectTab(AppNav.map),
                    icon: const Icon(Icons.map_outlined, size: 18),
                    label: const Text('На карте'),
                    style: TextButton.styleFrom(
                      foregroundColor: AtlasColors.ink,
                      minimumSize: const Size(44, 44),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (visible.isEmpty)
            SliverPadding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 32),
              sliver: SliverToBoxAdapter(
                child: Text(
                  'Ничего не нашлось. Попробуйте другую категорию '
                  'или название.',
                  style: AtlasText.body,
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 32),
              sliver: SliverGrid.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  mainAxisExtent: tileExtent,
                ),
                itemCount: visible.length,
                itemBuilder: (context, index) {
                  final place = visible[index];
                  return PlaceTile(
                    place: place,
                    visited: store.isVisited(place.id),
                    onTap: () => openPlace(context, place.id),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.visited,
    required this.total,
    required this.searching,
    required this.onToggleSearch,
  });

  final int visited;
  final int total;
  final bool searching;
  final VoidCallback onToggleSearch;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text.rich(
          TextSpan(
            text: 'atlas',
            style: AtlasText.wordmark,
            children: [
              TextSpan(
                text: '.',
                style: AtlasText.wordmark.copyWith(color: AtlasColors.accent),
              ),
            ],
          ),
        ),
        const Spacer(),
        Semantics(
          label: 'Посещено $visited мест из $total',
          excludeSemantics: true,
          child: Container(
            height: 36,
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 12),
            decoration: const ShapeDecoration(
              color: AtlasColors.surface,
              shape: StadiumBorder(),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.place_outlined,
                  size: 18,
                  color: AtlasColors.accent,
                ),
                const SizedBox(width: 6),
                Text('$visited из $total', style: AtlasText.label),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        RoundIconButton(
          icon: searching ? Icons.close : Icons.search,
          tooltip: searching ? 'Закрыть поиск' : 'Поиск',
          onPressed: onToggleSearch,
          background: AtlasColors.ink,
          foreground: AtlasColors.onInk,
        ),
      ],
    );
  }
}
