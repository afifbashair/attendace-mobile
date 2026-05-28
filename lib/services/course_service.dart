import '../models/course_model.dart';

import 'api_service.dart';

class CourseService {

  final api =
      ApiService().dio;

  // =========================
  // GET COURSES
  // =========================

  Future<List<CourseModel>>
      getCourses() async {

    try {

      final res =
          await api.get(
        "/courses",
      );

      return (res.data as List)

          .map(
            (e) =>
                CourseModel
                    .fromJson(e),
          )

          .toList();

    } catch (e) {

      throw Exception(
        "Gagal mengambil course",
      );
    }
  }
}