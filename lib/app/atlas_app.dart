import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../data/progress_store.dart';
import '../theme/atlas_theme.dart';
import 'app_shell.dart';
import 'scopes.dart';

class AtlasApp extends StatefulWidget {
  const AtlasApp({super.key, required this.progress});

  final ProgressStore progress;

  @override
  State<AtlasApp> createState() => _AtlasAppState();
}

class _AtlasAppState extends State<AtlasApp> {
  final ValueNotifier<int> _tabs = ValueNotifier<int>(ShellTabs.explore);

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ProgressScope(
      store: widget.progress,
      child: ShellTabs(
        tabs: _tabs,
        child: MaterialApp(
          title: 'Atlas',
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
    );
  }
}
