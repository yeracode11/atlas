import 'progress_store.dart';

/// Стартовый прогресс для демо, чтобы экраны не были пустыми.
ProgressStore demoProgress() => ProgressStore(
      streakDays: 5,
      bestQuizScore: 7,
      visits: {
        'medeu': DateTime(2026, 11, 20),
        'koktobe': DateTime(2026, 12, 5),
        'cathedral': DateTime(2026, 12, 7),
      },
    );
