import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/app_colors.dart';
import 'package:flutter_application_1/constants/app_text_styles.dart';
import 'package:flutter_application_1/screens/order_screen.dart';
import 'package:flutter_application_1/constants/size_config.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String paymentMethod = "Cash on Delivery";

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.white,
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
          "Checkout",
          style: AppTextStyles.heading.copyWith(color: AppColors.textPrimary),
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(SizeConfig.screenWidth * .05),
        child: Column(
          children: [
            /// Shipping Address
            Container(
              padding: EdgeInsets.all(SizeConfig.screenWidth * .04),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        "Shipping Address",
                        style: AppTextStyles.heading.copyWith(fontSize: 20),
                      ),
                      const Spacer(),
                      TextButton(onPressed: () {}, child: const Text("Edit")),
                    ],
                  ),

                  const Divider(),

                  addressTile(Icons.person, "Tariqul Islam"),
                  addressTile(Icons.email, "tariqul@example.com"),
                  addressTile(Icons.phone, "+91 9876543210"),
                  addressTile(Icons.location_on, "Abu Dhabi, UAE"),
                ],
              ),
            ),

            SizedBox(height: SizeConfig.screenHeight * .025),

            /// Payment Method
            Container(
              padding: EdgeInsets.all(SizeConfig.screenWidth * .04),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Payment Method",
                    style: AppTextStyles.heading.copyWith(fontSize: 20),
                  ),

                  RadioListTile(
                    activeColor: AppColors.primary,
                    title: const Text("Cash on Delivery"),
                    value: "Cash on Delivery",
                    groupValue: paymentMethod,
                    onChanged: (value) {
                      setState(() {
                        paymentMethod = value!;
                      });
                    },
                  ),

                  RadioListTile(
                    activeColor: AppColors.primary,
                    title: const Text("Debit / Credit Card"),
                    value: "Card",
                    groupValue: paymentMethod,
                    onChanged: (value) {
                      setState(() {
                        paymentMethod = value!;
                      });
                    },
                  ),

                  RadioListTile(
                    activeColor: AppColors.primary,
                    title: const Text("Google Pay"),
                    value: "Google Pay",
                    groupValue: paymentMethod,
                    onChanged: (value) {
                      setState(() {
                        paymentMethod = value!;
                      });
                    },
                  ),
                ],
              ),
            ),

            SizedBox(height: SizeConfig.screenHeight * .025),

            /// Order Summary
            Container(
              padding: EdgeInsets.all(SizeConfig.screenWidth * .04),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        "Order Summary",
                        style: AppTextStyles.heading.copyWith(fontSize: 20),
                      ),
                    ],
                  ),

                  SizedBox(height: SizeConfig.screenHeight * .02),

                  summaryRow("Subtotal", "\$250.00"),
                  summaryRow("Delivery", "\$20.00"),
                  summaryRow("Discount", "-\$10.00"),

                  Divider(height: SizeConfig.screenHeight * .04),

                  summaryRow("Total", "\$260.00", isBold: true),
                ],
              ),
            ),

            SizedBox(height: SizeConfig.screenHeight * .04),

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
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const OrdersScreen()),
                  );
                },
                child: const Text(
                  "Place Order",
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

  Widget addressTile(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget summaryRow(String title, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(
            title,
            style: isBold
                ? AppTextStyles.heading.copyWith(fontSize: 18)
                : AppTextStyles.subtitle.copyWith(color: AppColors.textPrimary),
          ),
          const Spacer(),
          Text(
            value,
            style: isBold
                ? AppTextStyles.heading.copyWith(
                    fontSize: 18,
                    color: AppColors.primary,
                  )
                : AppTextStyles.subtitle.copyWith(color: AppColors.textPrimary),
          ),
        ],
      ),
    );
  }
}
