import 'package:e_commerse/services/api_services.dart';
import 'package:e_commerse/core/constants/shared_preferences.dart';
import 'package:e_commerse/widgets/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;

class AuthController extends GetxController {
  final isLoading = false.obs;
  final isSuccess = false.obs;
  final isFailed = false.obs;
  Future<void> login(
      String email, String password, BuildContext context) async {
    try {
      isLoading.value = true;
      dio.Response response =
          await ApiServices().login(email: email, password: password);

      if (response.statusCode == 201) {
        isSuccess.value = true;

        await SharedPrefsData.saveUserDetails(
            token: response.data["access_token"]);

        if (context.mounted) {
          customSnackbar(context, "Login Successful");
        }
      } else {
        isFailed.value == true;
        if (context.mounted) {
          customSnackbar(context, "Login Failed ");
        }
      }
    } catch (e) {
      isFailed.value == true;
      if (context.mounted) {
        customSnackbar(context, "Login Failed ");
      }
    } finally {
      isLoading.value = false;
    }
  }
}
