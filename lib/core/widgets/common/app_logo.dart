import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';

class AppLogo extends StatelessWidget {
  final double size;
  final bool showText;

  const AppLogo({
    super.key,
    this.size = 90,
    this.showText = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          "assets/images/logo.png",
          width: size,
          height: size,
        ),
        if (showText) ...[
          const SizedBox(height: AppSpacing.md),
          Text(
            "VivaSanté",
            style: AppTextStyles.heading1.copyWith(
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "Votre coach santé intelligent",
            style: AppTextStyles.bodySmall,
          ),
        ]
      ],
    );
  }
}
