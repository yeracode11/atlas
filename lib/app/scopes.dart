import 'package:flutter/widgets.dart';

import '../data/progress_store.dart';
import 'app_nav.dart';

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

/// Навигация по вкладкам. Лежит над MaterialApp, чтобы экраны поверх
/// вкладок (карточка места, квиз) могли переключать вкладки.
class NavScope extends InheritedNotifier<AppNav> {
  const NavScope({
    super.key,
    required AppNav nav,
    required super.child,
  }) : super(notifier: nav);

  static AppNav of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<NavScope>();
    assert(scope != null, 'NavScope не найден над этим виджетом');
    return scope!.notifier!;
  }

  static AppNav read(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<NavScope>();
    assert(scope != null, 'NavScope не найден над этим виджетом');
    return scope!.notifier!;
  }
}

/// Настройки карты. В тестах тайлы выключаются, чтобы не ходить в сеть.
class MapConfig extends InheritedWidget {
  const MapConfig({
    super.key,
    required this.enableTiles,
    required super.child,
  });

  final bool enableTiles;

  static bool tilesEnabled(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<MapConfig>()?.enableTiles ??
      true;

  @override
  bool updateShouldNotify(MapConfig oldWidget) =>
      oldWidget.enableTiles != enableTiles;
}
