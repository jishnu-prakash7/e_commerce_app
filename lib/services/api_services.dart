import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:e_commerse/core/constants/api_end_points.dart';
import 'package:e_commerse/core/constants/custom_exceptions.dart';
import 'package:e_commerse/core/constants/shared_preferences.dart';

class ApiServices {
  late Dio dio;

  ApiServices() {
    BaseOptions options = BaseOptions(
        receiveDataWhenStatusError: true,
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 30));

    dio = Dio(options);
  }

  Future login({
    required String email,
    required String password,
  }) async {
    try {
      final url = ApiEndPoints.baseUrl + ApiEndPoints.login;

      log("login url $url");

      Map params = {
        "email": "john@mail.com",
        "password": "changeme",
      };

      log('login request body: $params');
      final response = await dio.post(url,
          data: params,
          options: Options(headers: {
            'Content-Type': 'application/json',
          }));
      return response;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.badCertificate ||
          e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.sendTimeout) {
        throw CustomException("Connection Error!");
      } else if (e.type == DioExceptionType.receiveTimeout) {
        throw CustomException("Receive timeout!");
      } else {
        if (e.response == null || e.response!.statusCode == null) {
          throw CustomException();
        } else if (e.response!.statusCode! >= 400 &&
            e.response!.statusCode! < 500) {
          if (e.response!.statusCode == null) {
            throw CustomException("oops An Unexpected Error Occured");
          } else {
            throw CustomException(e.response!.data["message"] ??
                "oops An Unexpected Error Occured");
          }
        } else {
          throw CustomException("oops An Unexpected Error Occured");
        }
      }
    }
  }

  Future getProducts() async {
    try {
      final url = ApiEndPoints.baseUrl + ApiEndPoints.getProducts;

      log("get products list url $url");

      final response = await dio.get(url,
          data: {},
          options: Options(headers: {
            'Content-Type': 'application/json',
          }));
      return response;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.badCertificate ||
          e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.sendTimeout) {
        throw CustomException("Connection Error!");
      } else if (e.type == DioExceptionType.receiveTimeout) {
        throw CustomException("Receive timeout!");
      } else {
        if (e.response == null || e.response!.statusCode == null) {
          throw CustomException();
        } else if (e.response!.statusCode! >= 400 &&
            e.response!.statusCode! < 500) {
          if (e.response!.statusCode == null) {
            throw CustomException("oops An Unexpected Error Occured");
          } else {
            throw CustomException(e.response!.data["message"] ??
                "oops An Unexpected Error Occured");
          }
        } else {
          throw CustomException("oops An Unexpected Error Occured");
        }
      }
    }
  }

  Future getCategories() async {
    try {
      final url = ApiEndPoints.baseUrl + ApiEndPoints.getCategories;

      log("get categories list url $url");

      final response = await dio.get(url,
          data: {},
          options: Options(headers: {
            'Content-Type': 'application/json',
          }));
      return response;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.badCertificate ||
          e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.sendTimeout) {
        throw CustomException("Connection Error!");
      } else if (e.type == DioExceptionType.receiveTimeout) {
        throw CustomException("Receive timeout!");
      } else {
        if (e.response == null || e.response!.statusCode == null) {
          throw CustomException();
        } else if (e.response!.statusCode! >= 400 &&
            e.response!.statusCode! < 500) {
          if (e.response!.statusCode == null) {
            throw CustomException("oops An Unexpected Error Occured");
          } else {
            throw CustomException(e.response!.data["message"] ??
                "oops An Unexpected Error Occured");
          }
        } else {
          throw CustomException("oops An Unexpected Error Occured");
        }
      }
    }
  }

  Future getProfile() async {
    try {
      final url = ApiEndPoints.baseUrl + ApiEndPoints.profile;
      final token = await SharedPrefsData.getToken();

      log("get profile token $token");

      log("get profile url $url");

      final response = await dio.get(url,
          data: {},
          options: Options(headers: {
            'Content-Type': 'application/json',
            "Authorization": "Bearer $token"
          }));
      return response;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.badCertificate ||
          e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.sendTimeout) {
        throw CustomException("Connection Error!");
      } else if (e.type == DioExceptionType.receiveTimeout) {
        throw CustomException("Receive timeout!");
      } else {
        if (e.response == null || e.response!.statusCode == null) {
          throw CustomException();
        } else if (e.response!.statusCode! >= 400 &&
            e.response!.statusCode! < 500) {
          if (e.response!.statusCode == null) {
            throw CustomException("oops An Unexpected Error Occured");
          } else {
            throw CustomException(e.response!.data["message"] ??
                "oops An Unexpected Error Occured");
          }
        } else {
          throw CustomException("oops An Unexpected Error Occured");
        }
      }
    }
  }
}
