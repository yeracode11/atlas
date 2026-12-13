enum Region {
  asia('Азия'),
  europe('Европа'),
  africa('Африка'),
  americas('Америка');

  const Region(this.label);

  final String label;
}

/// Тип карточки внутри страны — нужен, чтобы строить стабильные ключи прогресса.
enum CardKind { place, dish, phrase }

class CountryFact {
  const CountryFact(this.label, this.value);

  final String label;
  final String value;
}

class Place {
  const Place({
    required this.tag,
    required this.name,
    required this.where,
    required this.fact,
  });

  final String tag;
  final String name;
  final String where;
  final String fact;
}

class Dish {
  const Dish({required this.name, required this.description});

  final String name;
  final String description;
}

class Phrase {
  const Phrase({required this.original, required this.translation});

  final String original;
  final String translation;
}

class QuizQuestion {
  const QuizQuestion({
    required this.topic,
    required this.question,
    required this.options,
    required this.answerIndex,
    required this.fact,
  });

  final String topic;
  final String question;
  final List<String> options;
  final int answerIndex;

  /// Короткий факт, который показывается после ответа.
  final String fact;

  String get answer => options[answerIndex];
}

class Country {
  const Country({
    required this.code,
    required this.name,
    required this.aboutName,
    required this.nativeName,
    required this.region,
    required this.subtitle,
    required this.latitude,
    required this.longitude,
    required this.capital,
    required this.currency,
    required this.language,
    required this.timeZone,
    required this.places,
    required this.dishes,
    required this.phrases,
    required this.quiz,
    this.featured = false,
  });

  /// ISO 3166-1 alpha-2.
  final String code;
  final String name;

  /// «о Японии», «об Италии» — для текстов вроде «Проверь, что знаешь …».
  final String aboutName;
  final String nativeName;
  final Region region;
  final String subtitle;
  final String latitude;
  final String longitude;
  final String capital;
  final String currency;
  final String language;
  final String timeZone;
  final List<Place> places;
  final List<Dish> dishes;
  final List<Phrase> phrases;
  final List<QuizQuestion> quiz;
  final bool featured;

  List<CountryFact> get facts => [
        CountryFact('СТОЛИЦА', capital),
        CountryFact('ВАЛЮТА', currency),
        CountryFact('ЯЗЫК', language),
        CountryFact('ВРЕМЯ', timeZone),
      ];

  String get summary => '$capital · $timeZone · $currency';

  int get cardCount => places.length + dishes.length + phrases.length;

  String cardKey(CardKind kind, int index) => '$code/${kind.name}/$index';

  Iterable<String> get cardKeys sync* {
    for (var i = 0; i < places.length; i++) {
      yield cardKey(CardKind.place, i);
    }
    for (var i = 0; i < dishes.length; i++) {
      yield cardKey(CardKind.dish, i);
    }
    for (var i = 0; i < phrases.length; i++) {
      yield cardKey(CardKind.phrase, i);
    }
  }
}
