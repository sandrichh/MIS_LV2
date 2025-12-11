import 'package:flutter/material.dart';
import 'screens/categories_screen.dart';
import 'screens/favorites_screen.dart';

class MealApp extends StatelessWidget {
  const MealApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meals',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const CategoriesScreen(),
      routes: {
        FavoritesScreen.routeName: (context) => const FavoritesScreen(),
      },
    );
  }
}

