import 'package:flutter/material.dart';

import '../../app/navigation.dart';
import '../../app/scopes.dart';
import '../../data/countries.dart';
import '../../data/models.dart';
import '../../shared/widgets/card_sheet.dart';
import '../../shared/widgets/country_flag.dart';
import '../../shared/widgets/round_icon_button.dart';
import '../../shared/widgets/section_header.dart';
import '../../theme/atlas_colors.dart';
import '../../theme/atlas_text.dart';
import 'widgets/dish_list.dart';
import 'widgets/fact_grid.dart';
import 'widgets/phrase_list.dart';
import 'widgets/place_card.dart';
import 'widgets/quiz_cta_card.dart';

/// Карточка страны: факты, квиз, места, еда, фразы.
class CountryScreen extends StatefulWidget {
  const CountryScreen({super.key, required this.code});

  final String code;

  @override
  State<CountryScreen> createState() => _CountryScreenState();
}

class _CountryScreenState extends State<CountryScreen> {
  bool _saved = false;

  void _openPlace(Country country, int index) {
    final place = country.places[index];
    ProgressScope.read(context).openCard(country.cardKey(CardKind.place, index));
    showCardSheet(
      context,
      kicker: place.tag.toUpperCase(),
      title: place.name,
      subtitle: place.where,
      body: place.fact,
    );
  }

  void _openDish(Country country, int index) {
    final dish = country.dishes[index];
    ProgressScope.read(context).openCard(country.cardKey(CardKind.dish, index));
    showCardSheet(
      context,
      kicker: 'ЕДА · ${country.name.toUpperCase()}',
      title: dish.name,
      body: dish.description,
    );
  }

  @override
  Widget build(BuildContext context) {
    final country = countryByCode(widget.code);
    final store = ProgressScope.of(context);
    final placeListHeight = MediaQuery.textScalerOf(context).scale(180) + 50;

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
                  tooltip: _saved ? 'Убрать из сохранённых' : 'Сохранить страну',
                  onPressed: () => setState(() => _saved = !_saved),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CountryFlag(code: country.code, width: 96),
                const Spacer(),
                Text(
                  '${country.latitude}\n${country.longitude}',
                  textAlign: TextAlign.end,
                  style: AtlasText.monoSized(12, letterSpacing: 0)
                      .copyWith(height: 1.5),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ExcludeSemantics(
              child: Text(
                country.code,
                style: AtlasText.hero,
                textScaler: TextScaler.noScaling,
              ),
            ),
            const SizedBox(height: 4),
            Semantics(
              header: true,
              child: Text.rich(
                TextSpan(
                  text: '${country.name} ',
                  style: AtlasText.countryName,
                  children: [
                    TextSpan(
                      text: country.nativeName,
                      style: AtlasText.display(
                        34,
                        weight: FontWeight.w500,
                        color: AtlasColors.faint,
                        lineHeight: 40,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(country.subtitle, style: AtlasText.body),
            const SizedBox(height: 24),
            FactGrid(facts: country.facts),
            const SizedBox(height: 20),
            QuizCtaCard(
              country: country,
              stamp: store.stampFor(country.code),
              onStart: () => openQuiz(context, country.code),
            ),
            const SizedBox(height: 32),
            SectionHeader(
              title: 'Места',
              trailing: '${store.openedOfKind(country, CardKind.place)} '
                  'из ${country.places.length}',
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: placeListHeight,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                itemCount: country.places.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) => PlaceCard(
                  place: country.places[index],
                  number: index + 1,
                  opened: store.isOpened(country.cardKey(CardKind.place, index)),
                  onTap: () => _openPlace(country, index),
                ),
              ),
            ),
            const SizedBox(height: 32),
            SectionHeader(
              title: 'Еда',
              trailing: '${store.openedOfKind(country, CardKind.dish)} '
                  'из ${country.dishes.length}',
            ),
            const SizedBox(height: 12),
            DishList(
              dishes: country.dishes,
              isOpened: (index) =>
                  store.isOpened(country.cardKey(CardKind.dish, index)),
              onTap: (index) => _openDish(country, index),
            ),
            const SizedBox(height: 32),
            SectionHeader(
              title: 'Фразы',
              trailing: '${store.openedOfKind(country, CardKind.phrase)} '
                  'из ${country.phrases.length}',
            ),
            const SizedBox(height: 12),
            PhraseList(
              phrases: country.phrases,
              isLearned: (index) =>
                  store.isOpened(country.cardKey(CardKind.phrase, index)),
              onLearned: (index) => ProgressScope.read(context)
                  .openCard(country.cardKey(CardKind.phrase, index)),
            ),
          ],
        ),
      ),
    );
  }
}
