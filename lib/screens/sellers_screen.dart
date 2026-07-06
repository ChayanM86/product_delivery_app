import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/app_colors.dart';
import 'package:flutter_application_1/constants/app_text_styles.dart';
import 'package:flutter_application_1/widgets/search_bar.dart';
import 'package:flutter_application_1/constants/size_config.dart';

class SellersScreen extends StatefulWidget {
  const SellersScreen({super.key});

  @override
  State<SellersScreen> createState() => _SellersScreenState();
}

class _SellersScreenState extends State<SellersScreen> {
  int selectedCategory = 0;

  final List<String> categories = const [
    "All",
    "Vegetables",
    "Fruits",
    "Meat",
    "Bakery",
  ];

  final List<Map<String, dynamic>> sellers = [
    {
      "name": "Fresh Mart",
      "rating": 4.9,
      "distance": "1.2 km",
      "time": "15 min",
      "image": "assets/images/grocery.png",
    },
    {
      "name": "Green Grocery",
      "rating": 4.8,
      "distance": "2.5 km",
      "time": "20 min",
      "image": "assets/images/grocery.png",
    },
    {
      "name": "Organic Foods",
      "rating": 4.7,
      "distance": "3.1 km",
      "time": "25 min",
      "image": "assets/images/grocery.png",
    },
    {
      "name": "Daily Basket",
      "rating": 4.9,
      "distance": "1.8 km",
      "time": "18 min",
      "image": "assets/images/grocery.png",
    },
  ];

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
          "Top Sellers",
          style: AppTextStyles.heading.copyWith(color: AppColors.textPrimary),
        ),
      ),

      body: Padding(
        padding: EdgeInsets.all(SizeConfig.screenWidth * .04),
        child: Column(
          children: [
            /// Search Bar
            const CustomSearchBar(hintText: "Search sellers..."),

            SizedBox(height: SizeConfig.screenHeight * .02),

            /// Categories
            SizedBox(
              height: SizeConfig.screenHeight * .055,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final selected = selectedCategory == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = index;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 10),
                      padding: EdgeInsets.symmetric(
                        horizontal: SizeConfig.screenWidth * .05,
                      ),
                      decoration: BoxDecoration(
                        color: selected ? AppColors.primary : AppColors.white,
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          color: selected
                              ? AppColors.primary
                              : AppColors.borderGrey,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          categories[index],
                          style: TextStyle(
                            color: selected
                                ? AppColors.white
                                : AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: SizeConfig.screenHeight * .02),

            /// Sellers List
            Expanded(
              child: ListView.builder(
                itemCount: sellers.length,
                itemBuilder: (context, index) {
                  final seller = sellers[index];

                  return Card(
                    elevation: 2,
                    color: AppColors.white,
                    margin: EdgeInsets.only(
                      bottom: SizeConfig.screenHeight * .02,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(SizeConfig.screenWidth * .035),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: SizeConfig.screenWidth * .09,
                            backgroundImage: AssetImage(seller["image"]),
                          ),

                          SizedBox(width: SizeConfig.screenWidth * .04),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  seller["name"],
                                  style: AppTextStyles.heading.copyWith(
                                    fontSize: 18,
                                  ),
                                ),

                                SizedBox(
                                  height: SizeConfig.screenHeight * .006,
                                ),

                                Row(
                                  children: [
                                    const Icon(
                                      Icons.star,
                                      color: Colors.orange,
                                      size: 18,
                                    ),

                                    const SizedBox(width: 4),

                                    Text(
                                      seller["rating"].toString(),
                                      style: AppTextStyles.subtitle,
                                    ),

                                    const SizedBox(width: 15),

                                    const Icon(
                                      Icons.location_on,
                                      color: Colors.red,
                                      size: 18,
                                    ),

                                    Text(
                                      seller["distance"],
                                      style: AppTextStyles.subtitle,
                                    ),
                                  ],
                                ),

                                SizedBox(
                                  height: SizeConfig.screenHeight * .006,
                                ),

                                Row(
                                  children: [
                                    const Icon(
                                      Icons.timer,
                                      color: AppColors.primary,
                                      size: 18,
                                    ),

                                    const SizedBox(width: 5),

                                    Text(
                                      seller["time"],
                                      style: AppTextStyles.subtitle,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                            ),
                            onPressed: () {},
                            child: const Text(
                              "Follow",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
