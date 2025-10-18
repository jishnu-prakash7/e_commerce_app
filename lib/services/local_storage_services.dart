import 'dart:convert';
import 'dart:developer';

import 'package:e_commerse/models/categories_list_model.dart';
import 'package:e_commerse/models/product_list_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

class LocalStorageService {
  final Box productBox = Hive.box('products');
  final Box categoryBox = Hive.box('categories');
  final Box cartBox = Hive.box('cart');

  Future<void> saveProducts(List<ProductListModel> products) async {
    await productBox.put(
        'products_data', products.map((p) => p.toJson()).toList());
  }

  List<ProductListModel> getProducts() {
    try {
      final data = productBox.get('products_data') as List?;
      if (data == null || data.isEmpty) return [];

      return data.map((item) {
        final jsonString = jsonEncode(item);
        final Map<String, dynamic> jsonMap = jsonDecode(jsonString);
        return ProductListModel.fromJson(jsonMap);
      }).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> saveCategories(List<CategoriesListModel> categories) async {
    await categoryBox.put(
        'categories_data', categories.map((c) => c.toJson()).toList());
  }

  List<CategoriesListModel> getCategories() {
    try {
      final data = categoryBox.get('categories_data') as List?;
      if (data == null || data.isEmpty) return [];

      return data.map((item) {
        final jsonString = jsonEncode(item);
        final Map<String, dynamic> jsonMap = jsonDecode(jsonString);
        return CategoriesListModel.fromJson(jsonMap);
      }).toList();
    } catch (e) {
      return [];
    }
  }

  Future<bool> addToCart(ProductListModel product) async {
    try {
      final existingData = cartBox.get('cart_data') as List? ?? [];
      final cartList =
          existingData.map((e) => Map<String, dynamic>.from(e as Map)).toList();

      final index = cartList.indexWhere((item) => item['id'] == product.id);
      if (index == -1) {
        cartList.add(product.toJson());
        await cartBox.put('cart_data', cartList);
      }

      return true;
    } catch (e) {
      log("Error adding to cart: $e");
      return false;
    }
  }

  List<ProductListModel> getCartItems() {
    try {
      final data = cartBox.get('cart_data') as List?;
      if (data == null || data.isEmpty) return [];

      return data.map((item) {
        final jsonString = jsonEncode(item);
        final Map<String, dynamic> jsonMap = jsonDecode(jsonString);
        return ProductListModel.fromJson(jsonMap);
      }).toList();
    } catch (e) {
      return [];
    }
  }

  Future<bool> removeFromCart(int id) async {
    try {
      final existingData = cartBox.get('cart_data') as List? ?? [];
      final cartList =
          existingData.map((e) => Map<String, dynamic>.from(e as Map)).toList();

      cartList.removeWhere((item) => item['id'] == id);
      await cartBox.put('cart_data', cartList);

      return true;
    } catch (e) {
      log("Error removing from cart: $e");
      return false;
    }
  }

  Future<bool> updateCartQuantity(int productId, int newQuantity) async {
    try {
      final existingData = cartBox.get('cart_data') as List? ?? [];
      final cartList =
          existingData.map((e) => Map<String, dynamic>.from(e as Map)).toList();

      final index = cartList.indexWhere((item) => item['id'] == productId);
      if (index != -1) {
        if (newQuantity <= 0) {
          cartList.removeAt(index);
        } else {
          cartList[index]['quantity'] = newQuantity;
        }
        await cartBox.put('cart_data', cartList);
        return true;
      }

      return false;
    } catch (e) {
      log("Error updating cart quantity: $e");
      return false;
    }
  }
}
