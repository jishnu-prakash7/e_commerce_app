import 'package:e_commerse/controllers/cart_controller.dart';
import 'package:e_commerse/core/utils/size_config.dart';
import 'package:e_commerse/models/product_list_model.dart';
import 'package:e_commerse/widgets/custom_text.dart';
import 'package:e_commerse/views/home/widgets/home_card.dart';
import 'package:e_commerse/views/home/widgets/shimmer_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final CartController cartController = Get.put(CartController());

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
          text: "Cart",
          fontWeight: FontWeight.w900,
          textColor: Colors.black,
        ),
      ),
      body: Obx(() {
        if (cartController.isLoading.value) {
          return buildShimmerGrid();
        }

        if (cartController.cartItems.isEmpty) {
          return Center(
            child: CustomText(
              fontSize: sizeHelper.getTextSize(15),
              text: "No items available",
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
          itemCount: cartController.cartItems.length,
          itemBuilder: (context, index) {
            ProductListModel product = cartController.cartItems[index];
            return buildProductCard(product: product);
          },
        );
      }),
    );
  }
}
