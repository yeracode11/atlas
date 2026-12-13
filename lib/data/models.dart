enum PlaceCategory {
  mountains('Горы'),
  city('Город'),
  culture('Культура');

  const PlaceCategory(this.label);

  final String label;
}

class PlaceFact {
  const PlaceFact(this.label, this.value);

  final String label;
  final String value;
}

/// Точка внутри места: что именно стоит посмотреть.
class Spot {
  const Spot(this.name, this.description);

  final String name;
  final String description;
}

class Place {
  const Place({
    required this.id,
    required this.number,
    required this.code,
    required this.name,
    required this.nativeName,
    required this.category,
    required this.latitude,
    required this.longitude,
    required this.heroValue,
    required this.heroUnit,
    required this.shortMetric,
    required this.summary,
    required this.description,
    required this.facts,
    required this.spots,
    required this.didYouKnow,
    this.featured = false,
  });

  /// Стабильный ключ для прогресса и навигации.
  final String id;
  final int number;

  /// Три буквы для штампа: «КОК», «МЕД».
  final String code;
  final String name;

  /// Название на казахском; `null`, если совпадает с русским.
  final String? nativeName;
  final PlaceCategory category;
  final double latitude;
  final double longitude;

  /// Крупная цифра на карточке места («1100») и подпись к ней.
  final String heroValue;
  final String heroUnit;

  /// Короткая метрика для списков: «1100 м», «с 1907 года».
  final String shortMetric;
  final String summary;
  final String description;
  final List<PlaceFact> facts;
  final List<Spot> spots;
  final String didYouKnow;
  final bool featured;

  String get numberLabel => number.toString().padLeft(2, '0');

  String get coordinatesLabel =>
      '${latitude.toStringAsFixed(3)}, ${longitude.toStringAsFixed(3)}';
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
