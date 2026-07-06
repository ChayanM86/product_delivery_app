import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/app_colors.dart';
import 'package:flutter_application_1/constants/size_config.dart';

class SocialButton extends StatelessWidget {
  final IconData? icon;
  final Color? iconColor;
  final String? imageUrl;
  final VoidCallback? onTap;

  const SocialButton({
    super.key,
    this.icon,
    this.iconColor,
    this.imageUrl,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          height: SizeConfig.screenWidth * 0.15,
          width: SizeConfig.screenWidth * 0.15,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.grey.shade300),
            boxShadow: [
              BoxShadow(
                // ignore: deprecated_member_use
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Center(
            child: imageUrl != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      imageUrl!,
                      width: SizeConfig.screenWidth * 0.075,
                      height: SizeConfig.screenWidth * 0.075,
                      fit: BoxFit.contain,
                    ),
                  )
                : Icon(
                    icon,
                    color: iconColor,
                    size: SizeConfig.screenWidth * 0.08,
                  ),
          ),
        ),
      ),
    );
  }
}
