import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/app_colors.dart';
import 'package:flutter_application_1/constants/size_config.dart';

class CustomSearchBar extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final bool readOnly;
  final Widget? suffixIcon;

  const CustomSearchBar({
    super.key,
    this.controller,
    this.hintText = "Search here...",
    this.onChanged,
    this.onTap,
    this.readOnly = false,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: SizeConfig.screenHeight * 0.065,
      child: TextField(
        controller: controller,
        readOnly: readOnly,
        onTap: onTap,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: AppColors.hintText,
            fontSize: SizeConfig.screenWidth * 0.04,
          ),
          filled: true,
          fillColor: AppColors.white,
          prefixIcon: const Icon(Icons.search, color: AppColors.grey),
          suffixIcon: suffixIcon,
          contentPadding: EdgeInsets.symmetric(
            vertical: SizeConfig.screenHeight * 0.018,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(SizeConfig.screenWidth * 0.08),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(SizeConfig.screenWidth * 0.08),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(SizeConfig.screenWidth * 0.08),
            borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
          ),
        ),
      ),
    );
  }
}
