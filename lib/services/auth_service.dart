import 'package:dio/dio.dart';

import '../models/user_model.dart';

import '../utils/storage_helper.dart';

import 'api_service.dart';

class AuthService {

  final api =
      ApiService().dio;

  // =========================
  // LOGIN
  // =========================

  Future<UserModel?> login(

    String email,

    String password,

  ) async {

    try {

      final res =
          await api.post(

        "/auth/login",

        data: {

          "email": email,

          "password": password,
        },
      );
      print(res.data);
      // SAVE TOKEN
      await StorageHelper
          .saveToken(
        res.data["token"],
      );

      return UserModel
          .fromJson(
        res.data["user"],
      );

    } on DioException catch (e) {

      throw Exception(

        e.response?.data["message"] ??
            "Login gagal",
      );
    }
  }
}