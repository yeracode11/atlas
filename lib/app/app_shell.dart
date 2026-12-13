import 'package:flutter/material.dart';

import '../features/explore/explore_screen.dart';
import '../features/passport/passport_screen.dart';
import '../features/quiz/quiz_list_screen.dart';
import '../theme/atlas_colors.dart';
import 'scopes.dart';

/// Три вкладки: обзор стран, квизы, паспорт.
class AppShell extends StatelessWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context) {
    final tabs = ShellTabs.of(context);
    return Scaffold(
      body: IndexedStack(
        index: tabs.value,
        children: const [
          ExploreScreen(),
          QuizListScreen(),
          PassportScreen(),
        ],
      ),
      bottomNavigationBar: DecoratedBox(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AtlasColors.line)),
        ),
        child: NavigationBar(
          selectedIndex: tabs.value,
          onDestinationSelected: (index) => tabs.value = index,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore),
              label: 'Обзор',
            ),
            NavigationDestination(
              icon: Icon(Icons.quiz_outlined),
              selectedIcon: Icon(Icons.quiz),
              label: 'Квизы',
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              selectedIcon: Icon(Icons.menu_book),
              label: 'Паспорт',
            ),
          ],
        ),
      ),
    );
  }
}
