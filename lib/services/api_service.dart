import 'package:dio/dio.dart';

import '../config/api_config.dart';

import '../utils/storage_helper.dart';

class ApiService {

  final Dio dio = Dio(
    BaseOptions(
      baseUrl: ApiConfig.baseUrl,
      headers: {
        "Content-Type":
            "application/json",
      },
    ),
  );

  ApiService() {

    dio.interceptors.add(

      InterceptorsWrapper(

        onRequest:
            (
              options,
              handler,
            ) async {

          final token =
              await StorageHelper
                  .getToken();

          if (token != null) {

            options.headers[
                "Authorization"] =
                "Bearer $token";
          }

          return handler.next(
            options,
          );
        },
      ),
    );
  }
}