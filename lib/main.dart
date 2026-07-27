import 'package:flutter/material.dart';

import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/constants/app_routes.dart';

void main() {
  runApp(const VivaSanteApp());
}

class VivaSanteApp extends StatelessWidget {
  const VivaSanteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "VivaSanté",
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}
