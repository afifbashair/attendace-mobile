import 'package:dio/dio.dart';

import 'api_service.dart';

class AttendanceService {

  final api =
      ApiService().dio;

  // =========================
  // CHECK IN
  // =========================

  Future<String> checkIn({

    required int meetingId,

    required int courseId,

    required int campusId,

    required double latitude,

    required double longitude,

  }) async {

    try {

      final res =
          await api.post(

        "/attendance/checkin",

        data: {

          "meeting_id":
              meetingId,

          "course_id":
              courseId,

          "campus_id":
              campusId,

          "latitude":
              latitude,

          "longitude":
              longitude,
        },
      );

      return res
              .data["message"] ??
          "Check in berhasil";

    } on DioException catch (e) {

      throw Exception(

        e.response?.data
                ["message"] ??
            "Check in gagal",
      );
    }
  }
}