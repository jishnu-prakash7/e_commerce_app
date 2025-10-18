import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerse/controllers/cart_controller.dart';
import 'package:e_commerse/controllers/category_controller.dart';
import 'package:e_commerse/controllers/products_controller.dart';
import 'package:e_commerse/core/utils/size_config.dart';
import 'package:e_commerse/models/categories_list_model.dart';
import 'package:e_commerse/models/product_list_model.dart';
import 'package:e_commerse/widgets/custom_text.dart';
import 'package:e_commerse/views/cart/cart_view.dart';
import 'package:e_commerse/views/home/widgets/home_card.dart';
import 'package:e_commerse/views/home/widgets/shimmer_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ProductsController productController = Get.put(ProductsController());
  final CategoryController categoryController = Get.put(CategoryController());
  final CartController cartController = Get.put(CartController());

  Future<void> loadData() async {
    await productController.getProducts();
    await categoryController.getCategories();
    cartController.getCart();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        shadowColor: Colors.white,
        title: CustomText(
          fontSize: sizeHelper.getTextSize(25),
          text: "Products",
          fontWeight: FontWeight.w900,
          textColor: Colors.black,
        ),
        actions: [
          InkWell(
            splashColor: Colors.transparent,
            hoverColor: Colors.transparent,
            focusColor: Colors.transparent,
            splashFactory: NoSplash.splashFactory,
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => CartScreen()));
            },
            child: Padding(
              padding: EdgeInsets.only(right: sizeHelper.getWidgetWidth(15)),
              child: Icon(Icons.shopping_bag_outlined),
            ),
          ),
        ],
      ),
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: Obx(() {
          return Padding(
            padding: EdgeInsets.all(sizeHelper.getWidgetHeight(8)),
            child: ListView(
              children: [
                CustomText(
                  fontSize: sizeHelper.getTextSize(25),
                  text: "Categories",
                  fontWeight: FontWeight.w900,
                  textColor: Colors.black,
                ),
                SizedBox(
                  height: sizeHelper.getWidgetHeight(20),
                ),
                ListView.separated(
                  separatorBuilder: (context, index) => Divider(),
                  shrinkWrap: true,
                  itemCount: categoryController.categoryItems.length,
                  itemBuilder: (context, index) {
                    CategoriesListModel item =
                        categoryController.categoryItems[index];
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          ClipOval(
                              child: CachedNetworkImage(
                                  height: sizeHelper.getWidgetWidth(40),
                                  width: sizeHelper.getWidgetWidth(40),
                                  imageUrl: item.image)),
                          SizedBox(
                            width: sizeHelper.getWidgetWidth(10),
                          ),
                          CustomText(
                            fontSize: sizeHelper.getTextSize(15),
                            text: item.name,
                            fontWeight: FontWeight.w600,
                            textColor: Colors.black,
                          ),
                        ],
                      ),
                    );
                  },
                )
              ],
            ),
          );
        }),
      ),
      body: RefreshIndicator(
        onRefresh: loadData,
        color: Colors.black,
        backgroundColor: Colors.white,
        child: Obx(() {
          if (productController.isLoading.value) {
            return buildShimmerGrid();
          }

          if (productController.products.isEmpty) {
            return Center(
              child: CustomText(
                fontSize: sizeHelper.getTextSize(15),
                text: "No products available",
                fontWeight: FontWeight.normal,
                textColor: Colors.grey,
              ),
            );
          }

          return GridView.builder(
            padding: EdgeInsets.all(sizeHelper.getWidgetHeight(12)),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: sizeHelper.getWidgetHeight(12),
              crossAxisSpacing: sizeHelper.getWidgetWidth(12),
              childAspectRatio: 0.7,
            ),
            itemCount: productController.products.length,
            itemBuilder: (context, index) {
              ProductListModel product = productController.products[index];
              return buildProductCard(product: product);
            },
          );
        }),
      ),
    );
  }
}
