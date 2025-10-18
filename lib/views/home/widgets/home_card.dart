

import 'package:e_commerse/controllers/cart_controller.dart';
import 'package:e_commerse/core/constants/cached_network_image.dart';
import 'package:e_commerse/core/utils/size_config.dart';
import 'package:e_commerse/models/product_list_model.dart';
import 'package:e_commerse/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Widget buildProductCard({
  required ProductListModel product,
}) {
  final CartController cartController = Get.find<CartController>();

  int getCartQuantity() {
    final cartItem = cartController.cartItems
        .firstWhereOrNull((item) => item.id == product.id);
    return cartItem?.quantity ?? 0;
  }

  return Obx(() {
    final isInCart = cartController.isInCart(product.id);
    final quantity = getCartQuantity();

    return Card(
      color: Colors.white,
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(sizeHelper.getWidgetWidth(13)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: CachedProductImage(
              imageUrl: product.images.first,
              width: double.infinity,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(sizeHelper.getWidgetWidth(8)),
            child: CustomText(
              fontSize: sizeHelper.getTextSize(15),
              text: product.title,
              fontWeight: FontWeight.bold,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textColor: Colors.black,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(sizeHelper.getWidgetWidth(8)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  fontSize: sizeHelper.getTextSize(15),
                  text: "\$${product.price}",
                  fontWeight: FontWeight.w500,
                  textColor: Colors.green,
                ),

                Row(
                  children: [
                    if (isInCart)
                      InkWell(
                        onTap: () async {
                          if (quantity - 1 <= 0) {
                            await cartController.removeFromCart(product.id);
                          } else {
                            await cartController.updateQuantity(
                                product.id, quantity - 1);
                          }
                        },
                        child: Container(
                          padding: EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Icon(Icons.remove, size: 18),
                        ),
                      ),
                    if (isInCart) SizedBox(width: sizeHelper.getWidgetWidth(8)),
                    if (isInCart)
                      SizedBox(
                        width: 20,
                        child: CustomText(
                          align: TextAlign.center,
                          fontSize: sizeHelper.getTextSize(15),
                          text: "$quantity",
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    if (isInCart) SizedBox(width: sizeHelper.getWidgetWidth(8)),
                    InkWell(
                      onTap: () async {
                        if (isInCart) {
                          await cartController.updateQuantity(
                              product.id, quantity + 1);
                        } else {
                          await cartController.addCart(product);
                        }
                      },
                      child: Container(
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.add, size: 18),
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  });
}
