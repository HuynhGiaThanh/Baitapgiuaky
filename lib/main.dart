import 'package:flutter/material.dart';
import 'package:flutter_baigiuaky_nhom5/HuynhGiaThanh.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_baigiuaky_nhom5/BmiCalculatorScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDark = false;

  void _toggleTheme() {
    setState(() => _isDark = !_isDark);
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData light = ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
    );

    final ThemeData dark = ThemeData.dark().copyWith(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.deepPurple,
        brightness: Brightness.dark,
      ),
    );

    // Cấu hình GoRouter
    final GoRouter router = GoRouter(
      routes: <RouteBase>[
        GoRoute(
          path: '/',
          builder: (BuildContext context, GoRouterState state) {
            return HuynhGiaThanhMain(
              isDark: _isDark,
              onToggleTheme: _toggleTheme,
            );
          },
          routes: <RouteBase>[
            GoRoute(
              path: 'bmi',
              builder: (BuildContext context, GoRouterState state) {
                return const BmiCalculatorScreen();
              },
            ),
          ],
        ),
      ],
    );

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: light,
      darkTheme: dark,
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      routerConfig: router,
    );
  }
}
