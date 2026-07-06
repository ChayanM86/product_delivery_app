import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/app_colors.dart';
import 'package:flutter_application_1/constants/app_text_styles.dart';
import 'package:flutter_application_1/constants/size_config.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final String? buttonText;
  final VoidCallback? onPressed;

  const SectionTitle({
    super.key,
    required this.title,
    this.buttonText,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: SizeConfig.screenHeight * .008),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: AppTextStyles.heading.copyWith(
              color: AppColors.textPrimary,
              fontSize: SizeConfig.screenWidth * .055,
            ),
          ),

          if (buttonText != null)
            TextButton(
              onPressed: onPressed,
              child: Text(
                buttonText!,
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: SizeConfig.screenWidth * .038,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
