import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/app_colors.dart';
import 'package:flutter_application_1/constants/app_text_styles.dart';
import 'package:flutter_application_1/screens/sellers_screen.dart';
import 'package:flutter_application_1/constants/size_config.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    final orders = [
      {
        "id": "#ORD1001",
        "date": "12 July 2026",
        "status": "Delivered",
        "items": "5 Items",
        "price": "\$124.50",
        "color": AppColors.success,
      },
      {
        "id": "#ORD1002",
        "date": "10 July 2026",
        "status": "Processing",
        "items": "2 Items",
        "price": "\$65.00",
        "color": AppColors.warning,
      },
      {
        "id": "#ORD1003",
        "date": "08 July 2026",
        "status": "Cancelled",
        "items": "1 Item",
        "price": "\$42.75",
        "color": AppColors.error,
      },
      {
        "id": "#ORD1004",
        "date": "05 July 2026",
        "status": "Delivered",
        "items": "8 Items",
        "price": "\$210.00",
        "color": AppColors.success,
      },
    ];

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
          "My Orders",
          style: AppTextStyles.heading.copyWith(color: AppColors.textPrimary),
        ),
      ),

      body: ListView.builder(
        padding: EdgeInsets.all(SizeConfig.screenWidth * .04),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];

          return Container(
            margin: EdgeInsets.only(bottom: SizeConfig.screenHeight * .02),
            padding: EdgeInsets.all(SizeConfig.screenWidth * .04),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppColors.cardShadow,
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),

            child: Column(
              children: [
                /// Top Row
                Row(
                  children: [
                    CircleAvatar(
                      radius: SizeConfig.screenWidth * .07,
                      // ignore: deprecated_member_use
                      backgroundColor: (order["color"] as Color).withOpacity(
                        .15,
                      ),
                      child: Icon(
                        Icons.shopping_bag_outlined,
                        color: order["color"] as Color,
                      ),
                    ),

                    SizedBox(width: SizeConfig.screenWidth * .04),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            order["id"] as String,
                            style: AppTextStyles.title,
                          ),

                          SizedBox(height: SizeConfig.screenHeight * .004),

                          Text(
                            order["date"] as String,
                            style: AppTextStyles.subtitle,
                          ),
                        ],
                      ),
                    ),

                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: SizeConfig.screenWidth * .03,
                        vertical: SizeConfig.screenHeight * .006,
                      ),
                      decoration: BoxDecoration(
                        // ignore: deprecated_member_use
                        color: (order["color"] as Color).withOpacity(.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        order["status"] as String,
                        style: TextStyle(
                          color: order["color"] as Color,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: SizeConfig.screenHeight * .025),

                Row(
                  children: [
                    Text(
                      order["items"] as String,
                      style: AppTextStyles.subtitle.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),

                    const Spacer(),

                    Text(
                      order["price"] as String,
                      style: AppTextStyles.heading.copyWith(
                        fontSize: 18,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: SizeConfig.screenHeight * .025),

                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          minimumSize: Size(
                            double.infinity,
                            SizeConfig.screenHeight * .06,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {},
                        child: const Text("View Details"),
                      ),
                    ),

                    SizedBox(width: SizeConfig.screenWidth * .03),

                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          minimumSize: Size(
                            double.infinity,
                            SizeConfig.screenHeight * .06,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SellersScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          "Track Order",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
