import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_routes.dart';
import '../models/onboarding_model.dart';

class OnboardingController {
  final PageController pageController = PageController();

  int currentPage = 0;

  final List<OnboardingModel> pages = [
    const OnboardingModel(
      image: AppAssets.onboarding1,
      title: "Votre santé, réinventée",
      description:
          "Suivez votre santé grâce à une intelligence artificielle qui vous accompagne chaque jour.",
    ),
    const OnboardingModel(
      image: AppAssets.onboarding2,
      title: "Analysez vos repas avec l'IA",
      description:
          "Prenez une photo de votre repas et obtenez instantanément une analyse nutritionnelle complète.",
    ),
    const OnboardingModel(
      image: AppAssets.onboarding3,
      title: "Votre coach santé personnel",
      description:
          "Recevez des recommandations personnalisées pour améliorer votre alimentation, votre activité physique et votre bien-être.",
    ),
  ];

  void onPageChanged(int index) {
    currentPage = index;
  }

  void nextPage(BuildContext context) {
    if (currentPage < pages.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacementNamed(
        context,
        AppRoutes.login,
      );
    }
  }

  void skip(BuildContext context) {
    Navigator.pushReplacementNamed(
      context,
      AppRoutes.login,
    );
  }

  void dispose() {
    pageController.dispose();
  }
}
