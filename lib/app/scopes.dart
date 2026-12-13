import 'package:flutter/widgets.dart';

import '../data/progress_store.dart';

/// Даёт экранам доступ к [ProgressStore] и перестраивает их при изменениях.
class ProgressScope extends InheritedNotifier<ProgressStore> {
  const ProgressScope({
    super.key,
    required ProgressStore store,
    required super.child,
  }) : super(notifier: store);

  /// Подписывает виджет на изменения прогресса. Использовать в `build`.
  static ProgressStore of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<ProgressScope>();
    assert(scope != null, 'ProgressScope не найден над этим виджетом');
    return scope!.notifier!;
  }

  /// Без подписки. Использовать в обработчиках нажатий.
  static ProgressStore read(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<ProgressScope>();
    assert(scope != null, 'ProgressScope не найден над этим виджетом');
    return scope!.notifier!;
  }
}

/// Индекс активной вкладки нижней навигации.
/// Лежит над MaterialApp, чтобы экраны поверх вкладок могли переключать их.
class ShellTabs extends InheritedNotifier<ValueNotifier<int>> {
  const ShellTabs({
    super.key,
    required ValueNotifier<int> tabs,
    required super.child,
  }) : super(notifier: tabs);

  static const int explore = 0;
  static const int quizzes = 1;
  static const int passport = 2;

  static ValueNotifier<int> of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<ShellTabs>();
    assert(scope != null, 'ShellTabs не найден над этим виджетом');
    return scope!.notifier!;
  }

  static ValueNotifier<int> read(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<ShellTabs>();
    assert(scope != null, 'ShellTabs не найден над этим виджетом');
    return scope!.notifier!;
  }
}
