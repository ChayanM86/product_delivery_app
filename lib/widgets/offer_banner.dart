import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/app_colors.dart';
import 'package:flutter_application_1/constants/app_text_styles.dart';
import 'package:flutter_application_1/constants/size_config.dart';

class CustomOfferBanner extends StatelessWidget {
  final String title;
  final String subtitle;
  final String buttonText;
  final String image;
  final VoidCallback? onPressed;

  const CustomOfferBanner({
    super.key,
    this.title = "35% Discount",
    this.subtitle = "100% Guaranteed Fresh Grocery",
    this.buttonText = "Shop Now",
    this.image = "assets/images/grocery.png",
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: SizeConfig.screenHeight * 0.22,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.lightGreen,
        borderRadius: BorderRadius.circular(SizeConfig.screenWidth * 0.05),
      ),
      child: Row(
        children: [
          /// Left Section
          Expanded(
            flex: 6,
            child: Padding(
              padding: EdgeInsets.all(SizeConfig.screenWidth * 0.05),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.heading.copyWith(
                      color: AppColors.dark,
                      fontSize: SizeConfig.screenWidth * 0.06,
                    ),
                  ),

                  SizedBox(height: SizeConfig.screenHeight * 0.01),

                  Text(
                    subtitle,
                    style: AppTextStyles.subtitle.copyWith(
                      color: Colors.black54,
                    ),
                  ),

                  SizedBox(height: SizeConfig.screenHeight * 0.02),

                  SizedBox(
                    height: SizeConfig.screenHeight * 0.045,
                    child: ElevatedButton(
                      onPressed: onPressed,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                      child: Text(buttonText),
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// Right Section
          Expanded(
            flex: 4,
            child: Padding(
              padding: EdgeInsets.all(SizeConfig.screenWidth * 0.03),
              child: Image.asset(image, fit: BoxFit.contain),
            ),
          ),
        ],
      ),
    );
  }
}
