import 'package:flutter/material.dart';

class AppStateContainer extends StatefulWidget {
  final Widget child;
  const AppStateContainer({super.key, required this.child});

  static _AppStateContainerState of(BuildContext context) {
    return context.findAncestorStateOfType<_AppStateContainerState>()!;
  }

  @override
  State<AppStateContainer> createState() => _AppStateContainerState();
}

class _AppStateContainerState extends State<AppStateContainer> {
  String _language = 'en';
  ThemeMode _themeMode = ThemeMode.system;

  String get currentLanguage => _language;
  ThemeMode get currentThemeMode => _themeMode;

  void changeLanguage(String newLang) {
    setState(() {
      _language = newLang;
    });
  }

  void changeTheme(ThemeMode newMode) {
    setState(() {
      _themeMode = newMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = _themeMode == ThemeMode.dark ||
        (_themeMode == ThemeMode.system && MediaQuery.of(context).platformBrightness == Brightness.dark);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFFDFDFD),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
      ),
      themeMode: _themeMode,
      home: widget.child,
    );
  }
}