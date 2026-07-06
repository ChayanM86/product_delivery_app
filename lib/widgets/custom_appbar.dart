import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/app_colors.dart';
import 'package:flutter_application_1/constants/app_text_styles.dart';
import 'package:flutter_application_1/widgets/search_bar.dart';
import 'package:flutter_application_1/constants/size_config.dart';

class CustomAppbar extends StatelessWidget {
  final String userName;
  final String profileImage;
  final VoidCallback? onNotificationTap;

  const CustomAppbar({
    super.key,
    this.userName = "Tariqul Islam",
    this.profileImage = "assets/images/grocery.png",
    this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        left: SizeConfig.screenWidth * 0.05,
        right: SizeConfig.screenWidth * 0.05,
        top: SizeConfig.screenHeight * 0.02,
        bottom: SizeConfig.screenHeight * 0.03,
      ),
      decoration: BoxDecoration(
        color: AppColors.dark,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(SizeConfig.screenWidth * 0.08),
          bottomRight: Radius.circular(SizeConfig.screenWidth * 0.08),
        ),
      ),
      child: Column(
        children: [
          /// Profile Row
          Row(
            children: [
              CircleAvatar(
                radius: SizeConfig.screenWidth * 0.06,
                backgroundImage: AssetImage(profileImage),
              ),

              SizedBox(width: SizeConfig.screenWidth * 0.03),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Welcome",
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),

                    SizedBox(height: SizeConfig.screenHeight * 0.004),

                    Text(
                      userName,
                      style: AppTextStyles.heading.copyWith(
                        color: AppColors.white,
                        fontSize: SizeConfig.screenWidth * 0.055,
                      ),
                    ),
                  ],
                ),
              ),

              Material(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: onNotificationTap,
                  child: Container(
                    padding: EdgeInsets.all(SizeConfig.screenWidth * 0.03),
                    child: Icon(
                      Icons.notifications_none,
                      color: AppColors.dark,
                      size: SizeConfig.screenWidth * 0.07,
                    ),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: SizeConfig.screenHeight * 0.025),

          /// Search Bar
          const CustomSearchBar(),
        ],
      ),
    );
  }
}
