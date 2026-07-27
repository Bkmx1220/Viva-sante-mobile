import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/app_routes.dart';

class SplashController {
  Future<void> start(BuildContext context) async {
    // Durée minimale du splash
    await Future.delayed(const Duration(seconds: 2));

    if (!context.mounted) return;

    final prefs = await SharedPreferences.getInstance();

    // Vérifie si c'est le premier lancement
    final isFirstLaunch = prefs.getBool('first_launch') ?? true;

    if (isFirstLaunch) {
      await prefs.setBool('first_launch', false);

      if (!context.mounted) return;

      Navigator.pushReplacementNamed(
        context,
        AppRoutes.onboarding,
      );
      return;
    }

    // Vérifie si un token existe
    final token = prefs.getString('access');

    if (!context.mounted) return;

    if (token != null && token.isNotEmpty) {
      Navigator.pushReplacementNamed(
        context,
        AppRoutes.dashboard,
      );
    } else {
      Navigator.pushReplacementNamed(
        context,
        AppRoutes.login,
      );
    }
  }
}
