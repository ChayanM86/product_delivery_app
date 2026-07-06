import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/app_colors.dart';
import 'package:flutter_application_1/constants/app_text_styles.dart';
import 'package:flutter_application_1/models/product.dart';
import 'package:flutter_application_1/constants/size_config.dart';

class CustomProductCard extends StatelessWidget {
  final ProductModel product;
  final VoidCallback onTap;
  final VoidCallback? onAdd;

  const CustomProductCard({
    super.key,
    required this.product,
    required this.onTap,
    this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 3,
        shadowColor: AppColors.cardShadow,
        color: AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(SizeConfig.screenWidth * 0.05),
        ),
        child: Padding(
          padding: EdgeInsets.all(SizeConfig.screenWidth * 0.04),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Product Image
              Expanded(
                flex: 6,
                child: Center(
                  child: Hero(
                    tag: "product_${product.id}",
                    child: Image.asset(product.image, fit: BoxFit.contain),
                  ),
                ),
              ),

              SizedBox(height: SizeConfig.screenHeight * 0.01),

              /// Product Name
              Text(
                product.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.title,
              ),

              SizedBox(height: SizeConfig.screenHeight * 0.005),

              /// Category
              Text(product.category, style: AppTextStyles.subtitle),

              SizedBox(height: SizeConfig.screenHeight * 0.008),

              /// Rating
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.orange, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    product.rating.toString(),
                    style: AppTextStyles.subtitle,
                  ),
                ],
              ),

              SizedBox(height: SizeConfig.screenHeight * 0.01),

              /// Price + Add Button
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "\$${product.price.toStringAsFixed(2)}",
                      style: AppTextStyles.title.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  InkWell(
                    borderRadius: BorderRadius.circular(25),
                    onTap: onAdd,
                    child: CircleAvatar(
                      radius: SizeConfig.screenWidth * 0.04,
                      backgroundColor: AppColors.primary,
                      child: Icon(
                        Icons.add,
                        color: AppColors.white,
                        size: SizeConfig.screenWidth * 0.05,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
