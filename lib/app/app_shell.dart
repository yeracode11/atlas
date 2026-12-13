import 'package:flutter/material.dart';

import '../features/explore/explore_screen.dart';
import '../features/map/map_screen.dart';
import '../features/my_places/my_places_screen.dart';
import '../features/quiz/quiz_intro_screen.dart';
import '../theme/atlas_colors.dart';
import 'app_nav.dart';
import 'scopes.dart';

/// Четыре вкладки: обзор, карта, квиз, мои места.
///
/// Вкладка строится при первом открытии и дальше живёт в [IndexedStack],
/// поэтому карта не грузит тайлы, пока её не открыли.
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  final Set<int> _opened = {AppNav.explore};

  static const List<Widget> _screens = [
    ExploreScreen(),
    MapScreen(),
    QuizIntroScreen(),
    MyPlacesScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final nav = NavScope.of(context);
    _opened.add(nav.tab);
    return Scaffold(
      body: IndexedStack(
        index: nav.tab,
        children: [
          for (var i = 0; i < _screens.length; i++)
            _opened.contains(i) ? _screens[i] : const SizedBox.shrink(),
        ],
      ),
      bottomNavigationBar: DecoratedBox(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AtlasColors.line)),
        ),
        child: NavigationBar(
          selectedIndex: nav.tab,
          onDestinationSelected: nav.selectTab,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.grid_view_outlined),
              selectedIcon: Icon(Icons.grid_view_rounded),
              label: 'Обзор',
            ),
            NavigationDestination(
              icon: Icon(Icons.map_outlined),
              selectedIcon: Icon(Icons.map),
              label: 'Карта',
            ),
            NavigationDestination(
              icon: Icon(Icons.quiz_outlined),
              selectedIcon: Icon(Icons.quiz),
              label: 'Квиз',
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              selectedIcon: Icon(Icons.menu_book),
              label: 'Мои места',
            ),
          ],
        ),
      ),
    );
  }
}
