import 'package:e_commerse/services/api_services.dart';
import 'package:e_commerse/models/product_list_model.dart';
import 'package:e_commerse/services/local_storage_services.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;

class ProductsController extends GetxController {
  final isLoading = false.obs;
  final isFailed = false.obs;
  final products = <ProductListModel>[].obs;

  Future<void> getProducts() async {
    try {
      isLoading.value = true;
      dio.Response response = await ApiServices().getProducts();

      if (response.statusCode == 200) {
        List<ProductListModel> productsList = (response.data as List)
            .map((item) => ProductListModel.fromJson(item))
            .toList();

        products.value = productsList;

        await LocalStorageService().saveProducts(productsList);
      } else {
        isFailed.value == true;
      }
    } catch (e) {
      loadProductsFromLocal();
      isFailed.value == true;
    } finally {
      isLoading.value = false;
    }
  }

  void loadProductsFromLocal() {
    products.value = LocalStorageService().getProducts();
    
  }
}
