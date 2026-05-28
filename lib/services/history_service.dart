import '../models/attendance_model.dart';

import 'api_service.dart';

class HistoryService {

  final api =
      ApiService().dio;

  // =========================
  // GET HISTORY
  // =========================

  Future<List<AttendanceModel>>
      getHistory() async {

    try {

      final res =
          await api.get(
        "/attendance/me",
      );

      return (res.data["data"]
              as List)

          .map(
            (e) =>
                AttendanceModel
                    .fromJson(e),
          )

          .toList();

    } catch (e) {

      throw Exception(
        "Gagal mengambil history",
      );
    }
  }
}