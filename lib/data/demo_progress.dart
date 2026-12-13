import 'progress_store.dart';

/// Стартовый прогресс для демо, чтобы экраны не были пустыми.
ProgressStore demoProgress() => ProgressStore(
      streakDays: 5,
      stamps: {
        'KZ': Stamp(date: DateTime(2026, 11, 12), score: 5, total: 5),
        'IT': Stamp(date: DateTime(2026, 11, 28), score: 4, total: 5),
      },
      openedCards: {
        'JP/place/0',
        'JP/place/1',
        'JP/dish/0',
        'KZ/place/0',
        'KZ/place/1',
        'KZ/place/2',
        'KZ/dish/0',
        'KZ/dish/1',
        'KZ/phrase/1',
        'IT/place/0',
        'IT/dish/0',
        'IT/dish/1',
        'MA/place/0',
        'PE/place/0',
        'PE/dish/0',
        'PE/phrase/0',
      },
    );
