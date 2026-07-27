import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../models/onboarding_model.dart';

class OnboardingPage extends StatelessWidget {
  final OnboardingModel model;

  const OnboardingPage({
    super.key,
    required this.model,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        children: [
          const Spacer(),

          // Illustration
          Expanded(
            flex: 5,
            child: Image.asset(
              model.image,
              fit: BoxFit.contain,
            ),
          ),

          const SizedBox(height: AppSpacing.xl),

          // Titre
          Text(
            model.title,
            textAlign: TextAlign.center,
            style: AppTextStyles.heading2,
          ),

          const SizedBox(height: AppSpacing.md),

          // Description
          Text(
            model.description,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMedium,
          ),

          const Spacer(),
        ],
      ),
    );
  }
}
