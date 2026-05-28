import 'package:dio/dio.dart';

class AIService {

  final Dio dio = Dio(

    BaseOptions(
      baseUrl:
          "http://YOUR_IP:5000",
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