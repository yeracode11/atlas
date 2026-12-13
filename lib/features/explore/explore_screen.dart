import 'package:flutter/material.dart';

import '../../app/navigation.dart';
import '../../app/scopes.dart';
import '../../data/countries.dart';
import '../../data/models.dart';
import '../../shared/ru_plural.dart';
import '../../shared/widgets/round_icon_button.dart';
import '../../shared/widgets/section_header.dart';
import '../../theme/atlas_colors.dart';
import '../../theme/atlas_text.dart';
import 'widgets/country_tile.dart';
import 'widgets/featured_country_card.dart';
import 'widgets/region_chips.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _search = TextEditingController();
  Region? _region;
  bool _searching = false;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  String get _query => _search.text.trim().toLowerCase();

  bool get _isFiltering => _region != null || _query.isNotEmpty;

  List<Country> _visibleCountries(Country featured) {
    final query = _query;
    return countries.where((country) {
      if (!_isFiltering && country.code == featured.code) return false;
      if (_region != null && country.region != _region) return false;
      if (query.isNotEmpty &&
          !country.name.toLowerCase().contains(query) &&
          !country.code.toLowerCase().contains(query)) {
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
    final featured = countries.firstWhere((country) => country.featured);
    final visible = _visibleCountries(featured);
    final showFeatured = !_isFiltering;
    final tileExtent = MediaQuery.textScalerOf(context).scale(104) + 48;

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
                    streakDays: store.streakDays,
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
                        labelText: 'Страна или код',
                        prefixIcon: Icon(Icons.search),
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  Semantics(
                    header: true,
                    child: Text('Куда сегодня?', style: AtlasText.h1),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: RegionChips(
              selected: _region,
              onSelected: (region) => setState(() => _region = region),
            ),
          ),
          if (showFeatured)
            SliverPadding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 20, 20, 0),
              sliver: SliverToBoxAdapter(
                child: FeaturedCountryCard(
                  country: featured,
                  opened: store.openedFor(featured),
                  onTap: () => openCountry(context, featured.code),
                ),
              ),
            ),
          SliverPadding(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 24, 20, 12),
            sliver: SliverToBoxAdapter(
              child: SectionHeader(
                title: showFeatured ? 'Все страны' : 'Найдено',
                trailing: '${visible.length} '
                    '${pluralRu(visible.length, 'страна', 'страны', 'стран')}',
              ),
            ),
          ),
          if (visible.isEmpty)
            SliverPadding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 32),
              sliver: SliverToBoxAdapter(
                child: Text(
                  'Ничего не нашлось. Попробуйте другой регион или название.',
                  style: AtlasText.body,
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 0, 20, 32),
              sliver: SliverGrid.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  mainAxisExtent: tileExtent,
                ),
                itemCount: visible.length,
                itemBuilder: (context, index) {
                  final country = visible[index];
                  return CountryTile(
                    country: country,
                    progress: store.progressFor(country),
                    onTap: () => openCountry(context, country.code),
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
    required this.streakDays,
    required this.searching,
    required this.onToggleSearch,
  });

  final int streakDays;
  final bool searching;
  final VoidCallback onToggleSearch;

  @override
  Widget build(BuildContext context) {
    final days = pluralRu(streakDays, 'день', 'дня', 'дней');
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
          label: 'Серия: $streakDays $days подряд',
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
                  Icons.local_fire_department_outlined,
                  size: 18,
                  color: AtlasColors.accent,
                ),
                const SizedBox(width: 6),
                Text('$streakDays $days', style: AtlasText.label),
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
