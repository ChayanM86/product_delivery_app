import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/app_colors.dart';
import 'package:flutter_application_1/constants/app_text_styles.dart';
import 'package:flutter_application_1/data/product_data.dart';
import 'package:flutter_application_1/screens/checkout_screen.dart';
import 'package:flutter_application_1/constants/size_config.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final cartItems = List.from(productData.take(3));

  double get subtotal => cartItems.fold(0, (sum, item) => sum + item.price);

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "My Cart",
          style: AppTextStyles.heading.copyWith(color: AppColors.textPrimary),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          color: AppColors.textPrimary,
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: cartItems.isEmpty
          ? const Center(child: Text("Your cart is empty"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.all(SizeConfig.screenWidth * .04),
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final product = cartItems[index];

                      return Container(
                        margin: EdgeInsets.only(
                          bottom: SizeConfig.screenHeight * .02,
                        ),
                        padding: EdgeInsets.all(SizeConfig.screenWidth * .03),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            Container(
                              height: SizeConfig.screenWidth * .22,
                              width: SizeConfig.screenWidth * .22,
                              decoration: BoxDecoration(
                                color: AppColors.lightGrey,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: Image.asset(
                                  product.image,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),

                            SizedBox(width: SizeConfig.screenWidth * .04),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product.name,
                                    style: AppTextStyles.title,
                                  ),

                                  SizedBox(
                                    height: SizeConfig.screenHeight * .005,
                                  ),

                                  Text(
                                    product.category,
                                    style: AppTextStyles.subtitle,
                                  ),

                                  SizedBox(
                                    height: SizeConfig.screenHeight * .01,
                                  ),

                                  Text(
                                    "\$${product.price.toStringAsFixed(2)}",
                                    style: AppTextStyles.heading.copyWith(
                                      color: AppColors.primary,
                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Column(
                              children: [
                                IconButton(
                                  onPressed: () {},
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: Colors.red,
                                  ),
                                ),

                                Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: AppColors.borderGrey,
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    children: [
                                      IconButton(
                                        onPressed: () {},
                                        icon: const Icon(Icons.remove),
                                      ),
                                      const Text("1"),
                                      IconButton(
                                        onPressed: () {},
                                        icon: const Icon(Icons.add),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                Container(
                  padding: EdgeInsets.all(SizeConfig.screenWidth * .05),
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text("Subtotal", style: AppTextStyles.subtitle),
                          const Spacer(),
                          Text(
                            "\$${subtotal.toStringAsFixed(2)}",
                            style: AppTextStyles.title,
                          ),
                        ],
                      ),

                      SizedBox(height: SizeConfig.screenHeight * .015),

                      Row(
                        children: [
                          Text("Delivery", style: AppTextStyles.subtitle),
                          const Spacer(),
                          Text("\$20.00", style: AppTextStyles.title),
                        ],
                      ),

                      Divider(height: SizeConfig.screenHeight * .04),

                      Row(
                        children: [
                          Text("Total", style: AppTextStyles.heading),
                          const Spacer(),
                          Text(
                            "\$${(subtotal + 20).toStringAsFixed(2)}",
                            style: AppTextStyles.heading.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: SizeConfig.screenHeight * .03),

                      SizedBox(
                        width: double.infinity,
                        height: SizeConfig.screenHeight * .07,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(35),
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const CheckoutScreen(),
                              ),
                            );
                          },
                          child: const Text(
                            "Proceed to Checkout",
                            style: TextStyle(color: Colors.white, fontSize: 18),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
