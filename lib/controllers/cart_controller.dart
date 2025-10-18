import 'package:e_commerse/models/product_list_model.dart';
import 'package:e_commerse/services/local_storage_services.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  final isLoading = false.obs;
  final isFailed = false.obs;
  final cartItems = <ProductListModel>[].obs;

  Future<bool> addCart(ProductListModel product) async {
    bool isAdded = await LocalStorageService().addToCart(product);
    if (isAdded) getCart();
    return isAdded;
  }

  Future<bool> removeFromCart(int id) async {
    bool isRemoved = await LocalStorageService().removeFromCart(id);
    if (isRemoved) getCart();
    return isRemoved;
  }

  void getCart() {
    isLoading.value = true;
    cartItems.value = LocalStorageService().getCartItems();
    isLoading.value = false;
  }

  bool isInCart(int id) {
    return cartItems.any((item) => item.id == id);
  }

  Future<bool> updateQuantity(int productId, int newQuantity) async {
    bool updated =
        await LocalStorageService().updateCartQuantity(productId, newQuantity);
    if (updated) getCart(); 
    return updated;
  }
}
