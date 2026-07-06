import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/app_colors.dart';
import 'package:flutter_application_1/constants/app_strings.dart';
import 'package:flutter_application_1/data/product_data.dart';
import 'package:flutter_application_1/screens/all_product_screen.dart';
import 'package:flutter_application_1/screens/cart_screen.dart';
import 'package:flutter_application_1/screens/favourite_screen.dart';
import 'package:flutter_application_1/screens/product_details_screen.dart';
import 'package:flutter_application_1/screens/profile_screen.dart';
import 'package:flutter_application_1/widgets/bottom_navigation.dart';
import 'package:flutter_application_1/widgets/category_list.dart';
import 'package:flutter_application_1/widgets/custom_appbar.dart';
import 'package:flutter_application_1/widgets/offer_banner.dart';
import 'package:flutter_application_1/widgets/product_card.dart';
import 'package:flutter_application_1/widgets/section_title.dart';
import 'package:flutter_application_1/constants/size_config.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    final popularProducts = productData.where((e) => e.isPopular).toList();

    return Scaffold(
      backgroundColor: AppColors.background,

      bottomNavigationBar: CustomBottomNavigation(
        currentIndex: currentIndex,
        onTap: (index) {
          if (index == currentIndex) return;

          setState(() {
            currentIndex = index;
          });

          switch (index) {
            case 0:
              break;

            case 1:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const FavouriteScreen()),
              );
              break;

            case 2:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CartScreen()),
              );
              break;

            case 3:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ProfileScreen()),
              );
              break;
          }
        },
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const CustomAppbar(),

              SizedBox(height: SizeConfig.screenHeight * .02),

              const CategoryList(),

              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.screenWidth * .05,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Special Offers
                    const SectionTitle(title: AppStrings.specialOffers),

                    SizedBox(height: SizeConfig.screenHeight * .015),

                    CustomOfferBanner(onPressed: () {}),

                    SizedBox(height: SizeConfig.screenHeight * .03),

                    /// Popular Items
                    SectionTitle(
                      title: AppStrings.popularItems,
                      buttonText: "View All",
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AllProductsScreen(),
                          ),
                        );
                      },
                    ),

                    SizedBox(height: SizeConfig.screenHeight * .015),

                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: popularProducts.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 15,
                            mainAxisSpacing: 15,
                            childAspectRatio: .72,
                          ),
                      itemBuilder: (context, index) {
                        final product = popularProducts[index];

                        return CustomProductCard(
                          product: product,

                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    ProductDetailsScreen(product: product),
                              ),
                            );
                          },

                          onAdd: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                behavior: SnackBarBehavior.floating,
                                duration: const Duration(seconds: 1),
                                content: Text("${product.name} added to cart"),
                              ),
                            );
                          },
                        );
                      },
                    ),

                    SizedBox(height: SizeConfig.screenHeight * .03),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
