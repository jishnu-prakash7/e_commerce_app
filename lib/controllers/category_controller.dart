import 'package:e_commerse/models/categories_list_model.dart';
import 'package:e_commerse/services/api_services.dart';
import 'package:e_commerse/services/local_storage_services.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;
class CategoryController extends GetxController {
   final isLoading = false.obs;
  final isFailed = false.obs;
  final categoryItems = <CategoriesListModel>[].obs;

  Future<void> getCategories() async {
    try {
      isLoading.value = true;
      dio.Response response = await ApiServices().getCategories();

      if (response.statusCode == 200) {
        List<CategoriesListModel> categoriesList = (response.data as List)
            .map((item) => CategoriesListModel.fromJson(item))
            .toList();

        categoryItems.value = categoriesList;

        await LocalStorageService().saveCategories(categoriesList);
      } else {
        isFailed.value == true;
      }
    } catch (e) {
      loadCategoriesFromLocal();
      isFailed.value == true;
    } finally {
      isLoading.value = false;
    }
  }

  void loadCategoriesFromLocal() {
    categoryItems.value = LocalStorageService().getCategories();
    
  }
}