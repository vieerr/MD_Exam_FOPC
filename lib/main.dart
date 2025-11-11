import 'package:flutter/material.dart';
import 'config/theme.dart';
import 'config/routes.dart';
import 'views/home_view.dart';
import 'views/tree_calculator_view.dart';
import 'views/tree_result_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora de Árboles',
      debugShowCheckedModeBanner: false,

      // Configuración de temas
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.system, // Se adapta al tema del sistema
      // Configuración de rutas
      initialRoute: AppRoutes.home,
      routes: {
        AppRoutes.home: (context) => const HomeView(),
        AppRoutes.treeCalculator: (context) => const TreeCalculatorView(),
        AppRoutes.treeResult: (context) => const TreeResultView(),
      },
    );
  }
}
