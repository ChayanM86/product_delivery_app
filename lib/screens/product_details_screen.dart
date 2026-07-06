import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/app_colors.dart';
import 'package:flutter_application_1/constants/app_text_styles.dart';
import 'package:flutter_application_1/models/product.dart';
import 'package:flutter_application_1/screens/cart_screen.dart';
import 'package:flutter_application_1/constants/size_config.dart';

class ProductDetailsScreen extends StatelessWidget {
  final ProductModel product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: AppColors.textPrimary,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          product.name,
          style: AppTextStyles.heading.copyWith(
            color: AppColors.textPrimary,
            fontSize: SizeConfig.screenWidth * .055,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              product.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: Colors.red,
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(SizeConfig.screenWidth * .05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Product Image
            Center(
              child: Hero(
                tag: "product_${product.id}",
                child: Container(
                  height: SizeConfig.screenHeight * .32,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(25),
                    child: Image.asset(product.image, fit: BoxFit.contain),
                  ),
                ),
              ),
            ),

            SizedBox(height: SizeConfig.screenHeight * .03),

            /// Product Name
            Text(
              product.name,
              style: AppTextStyles.heading.copyWith(
                fontSize: SizeConfig.screenWidth * .07,
              ),
            ),

            SizedBox(height: SizeConfig.screenHeight * .01),

            /// Category
            Text(
              product.category,
              style: AppTextStyles.subtitle.copyWith(
                fontSize: SizeConfig.screenWidth * .04,
              ),
            ),

            SizedBox(height: SizeConfig.screenHeight * .02),

            /// Rating & Stock
            Row(
              children: [
                const Icon(Icons.star, color: Colors.orange),

                const SizedBox(width: 5),

                Text(product.rating.toString(), style: AppTextStyles.title),

                const Spacer(),

                Text("Stock : ${product.stock}", style: AppTextStyles.subtitle),
              ],
            ),

            SizedBox(height: SizeConfig.screenHeight * .025),

            /// Price
            Text(
              "\$${product.price.toStringAsFixed(2)}",
              style: AppTextStyles.heading.copyWith(
                color: AppColors.primary,
                fontSize: SizeConfig.screenWidth * .07,
              ),
            ),

            SizedBox(height: SizeConfig.screenHeight * .03),

            /// Description
            Text(
              "Description",
              style: AppTextStyles.heading.copyWith(
                fontSize: SizeConfig.screenWidth * .055,
              ),
            ),

            SizedBox(height: SizeConfig.screenHeight * .01),

            Text(
              product.description,
              style: AppTextStyles.subtitle.copyWith(height: 1.6),
            ),

            SizedBox(height: SizeConfig.screenHeight * .05),

            /// Add to Cart Button
            SizedBox(
              width: double.infinity,
              height: SizeConfig.screenHeight * .07,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(35),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartScreen()),
                  );
                },
                icon: const Icon(Icons.shopping_cart, color: Colors.white),
                label: const Text(
                  "Add to Cart",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),

            SizedBox(height: SizeConfig.screenHeight * .03),
          ],
        ),
      ),
    );
  }
}
