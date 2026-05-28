import 'package:dio/dio.dart';

class AIService {

  final Dio dio = Dio(

    BaseOptions(
      baseUrl:
          "https://presensi-be-276882742884.us-central1.run.app/",
    ),
  );

  Future<String> chat(
    String message,
  ) async {

    final response =
        await dio.post(

      "/ai/chat",

      data: {
        "message": message,
      },
    );

    return response
        .data["reply"];
  }
}