import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/buttons/primary_button.dart';
import '../../../../core/widgets/buttons/secondary_button.dart';

import '../controllers/onboarding_controller.dart';
import '../widgets/onboarding_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final OnboardingController controller = OnboardingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            /// Bouton Passer
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.md,
              ),
              child: Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    controller.skip(context);
                  },
                  child: const Text("Passer"),
                ),
              ),
            ),

            /// Pages
            Expanded(
              child: PageView.builder(
                controller: controller.pageController,
                itemCount: controller.pages.length,
                onPageChanged: (index) {
                  setState(() {
                    controller.onPageChanged(index);
                  });
                },
                itemBuilder: (context, index) {
                  return OnboardingPage(
                    model: controller.pages[index],
                  );
                },
              ),
            ),

            /// Indicateur
            SmoothPageIndicator(
              controller: controller.pageController,
              count: controller.pages.length,
              effect: WormEffect(
                dotHeight: 10,
                dotWidth: 10,
                activeDotColor: AppColors.primary,
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
              ),
              child: controller.currentPage == controller.pages.length - 1
                  ? PrimaryButton(
                      text: "Commencer",
                      onPressed: () {
                        controller.nextPage(context);
                      },
                    )
                  : PrimaryButton(
                      text: "Suivant",
                      onPressed: () {
                        controller.nextPage(context);
                      },
                    ),
            ),

            const SizedBox(height: AppSpacing.md),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
              ),
              child: SecondaryButton(
                text: "Passer",
                onPressed: () {
                  controller.skip(context);
                },
              ),
            ),

            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
    );
  }
}
