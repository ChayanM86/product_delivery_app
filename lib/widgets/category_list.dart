import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/app_colors.dart';
import 'package:flutter_application_1/constants/app_text_styles.dart';
import 'package:flutter_application_1/data/category_data.dart';
import 'package:flutter_application_1/constants/size_config.dart';

class CategoryList extends StatefulWidget {
  const CategoryList({super.key});

  @override
  State<CategoryList> createState() => _CategoryListState();
}

class _CategoryListState extends State<CategoryList> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: SizeConfig.screenHeight * 0.11,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.screenWidth * 0.04,
        ),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) =>
            SizedBox(width: SizeConfig.screenWidth * 0.04),
        itemBuilder: (context, index) {
          final category = categories[index];
          final bool isSelected = selectedIndex == index;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: Column(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  height: SizeConfig.screenWidth * 0.14,
                  width: SizeConfig.screenWidth * 0.14,
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : AppColors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        // ignore: deprecated_member_use
                        color: Colors.grey.withOpacity(.15),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Icon(
                    category["icon"],
                    color: isSelected ? AppColors.white : Colors.black87,
                    size: SizeConfig.screenWidth * 0.07,
                  ),
                ),

                SizedBox(height: SizeConfig.screenHeight * 0.01),

                Text(
                  category["title"],
                  style: AppTextStyles.subtitle.copyWith(
                    color: isSelected ? AppColors.primary : Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
