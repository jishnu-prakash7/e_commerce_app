import 'package:e_commerse/models/profile_model.dart';
import 'package:e_commerse/services/api_services.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;

class ProfileController extends GetxController {
  final isLoading = false.obs;
  final isFailed = false.obs;
  final Rx<ProfileModel> profileData = ProfileModel.fromJson({}).obs;

  Future<void> getProfile() async {
    try {
      isLoading.value = true;
      dio.Response response = await ApiServices().getProfile();

      if (response.statusCode == 200) {
        profileData.value = ProfileModel.fromJson(response.data);
      } else {
        isFailed.value == true;
      }
    } catch (e) {
      isFailed.value == true;
    } finally {
      isLoading.value = false;
    }
  }
}
