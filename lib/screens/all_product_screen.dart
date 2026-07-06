import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/app_colors.dart';
import 'package:flutter_application_1/constants/app_text_styles.dart';
import 'package:flutter_application_1/data/product_data.dart';
import 'package:flutter_application_1/models/product.dart';
import 'package:flutter_application_1/screens/product_details_screen.dart';
import 'package:flutter_application_1/widgets/product_card.dart';
import 'package:flutter_application_1/widgets/search_bar.dart';
import 'package:flutter_application_1/constants/size_config.dart';

class AllProductsScreen extends StatefulWidget {
  const AllProductsScreen({super.key});

  @override
  State<AllProductsScreen> createState() => _AllProductsScreenState();
}

class _AllProductsScreenState extends State<AllProductsScreen> {
  int selectedCategory = 0;

  final List<String> categories = const [
    "View All",
    "Trending",
    "New Seller",
    "Vendor",
  ];

  List<ProductModel> filteredProducts = [];

  @override
  void initState() {
    super.initState();
    filteredProducts = productData;
  }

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
          icon: const Icon(Icons.arrow_back_ios_new),
          color: AppColors.black,
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "All Products",
          style: AppTextStyles.heading.copyWith(
            color: AppColors.textPrimary,
            fontSize: SizeConfig.screenWidth * .055,
          ),
        ),
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: SizeConfig.screenWidth * .05),
        child: Column(
          children: [
            /// Search Bar
            CustomSearchBar(
              hintText: "Search products...",
              onChanged: (value) {
                setState(() {
                  filteredProducts = productData
                      .where(
                        (product) => product.name.toLowerCase().contains(
                          value.toLowerCase(),
                        ),
                      )
                      .toList();
                });
              },
            ),

            SizedBox(height: SizeConfig.screenHeight * .02),

            /// Categories
            SizedBox(
              height: SizeConfig.screenHeight * .05,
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
                      margin: const EdgeInsets.only(right: 12),
                      padding: EdgeInsets.symmetric(
                        horizontal: SizeConfig.screenWidth * .05,
                      ),
                      decoration: BoxDecoration(
                        color: selected ? AppColors.primary : AppColors.white,
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          color: selected
                              ? AppColors.primary
                              : Colors.grey.shade300,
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

            /// Products Grid
            Expanded(
              child: GridView.builder(
                itemCount: filteredProducts.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,
                  childAspectRatio: .72,
                ),
                itemBuilder: (context, index) {
                  final product = filteredProducts[index];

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
            ),
          ],
        ),
      ),
    );
  }
}
