import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../data/progress_store.dart';
import '../theme/atlas_theme.dart';
import 'app_nav.dart';
import 'app_shell.dart';
import 'scopes.dart';

class AtlasApp extends StatefulWidget {
  const AtlasApp({
    super.key,
    required this.progress,
    this.enableMapTiles = true,
  });

  final ProgressStore progress;

  /// Загружать ли тайлы OpenStreetMap. В тестах выключено.
  final bool enableMapTiles;

  @override
  State<AtlasApp> createState() => _AtlasAppState();
}

class _AtlasAppState extends State<AtlasApp> {
  final AppNav _nav = AppNav();

  @override
  void dispose() {
    _nav.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ProgressScope(
      store: widget.progress,
      child: NavScope(
        nav: _nav,
        child: MapConfig(
          enableTiles: widget.enableMapTiles,
          child: MaterialApp(
            title: 'Atlas · Алматы',
            debugShowCheckedModeBanner: false,
            theme: buildAtlasTheme(),
            locale: const Locale('ru'),
            supportedLocales: const [Locale('ru'), Locale('en')],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: const AppShell(),
          ),
        ),
      ),
    );
  }
}
