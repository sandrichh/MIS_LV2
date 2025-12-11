import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

import 'services/favorites_service.dart';
import 'services/notification_service.dart';
import 'services/api.dart';

import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await NotificationService.init();

  final meal = await MealApiService().randomMeal();
  await NotificationService.init();

  runApp(
    ChangeNotifierProvider(
      create: (_) => FavoritesService(),
      child: const MealApp(),
    ),
  );
}
