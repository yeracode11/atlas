import 'package:flutter/foundation.dart';

/// Состояние нижней навигации и запрос «показать место на карте».
class AppNav extends ChangeNotifier {
  static const int explore = 0;
  static const int map = 1;
  static const int quiz = 2;
  static const int myPlaces = 3;

  int _tab = explore;
  String? _focusedPlaceId;
  int _focusRequest = 0;

  int get tab => _tab;

  /// Место, которое карта должна показать при следующем открытии.
  String? get focusedPlaceId => _focusedPlaceId;

  /// Растёт с каждым запросом, чтобы карта отличала новый запрос от старого.
  int get focusRequest => _focusRequest;

  void selectTab(int tab) {
    if (tab == _tab) return;
    _tab = tab;
    notifyListeners();
  }

  void showOnMap(String placeId) {
    _tab = map;
    _focusedPlaceId = placeId;
    _focusRequest++;
    notifyListeners();
  }
}
