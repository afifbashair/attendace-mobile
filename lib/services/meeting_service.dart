import '../models/meeting_model.dart';

import 'api_service.dart';

class MeetingService {

  final api =
      ApiService().dio;

  // =========================
  // GET MEETING BY COURSE
  // =========================

  Future<List<MeetingModel>>
      getMeetings(
    int courseId,
  ) async {

    try {

      final res =
          await api.get(
        "/meetings/course/$courseId",
      );

      return (res.data as List)

          .map(
            (e) =>
                MeetingModel
                    .fromJson(e),
          )

          .toList();

    } catch (e) {

      throw Exception(
        "Gagal mengambil meeting",
      );
    }
  }
}