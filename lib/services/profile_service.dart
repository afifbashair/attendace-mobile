import '../models/profile_model.dart';
import 'api_service.dart';

class ProfileService {

  final api =
      ApiService().dio;

  // =========================
  // GET PROFILE
  // =========================

  Future<ProfileModel>
      getProfile() async {

    try {

      final res =
          await api.get(
        "/profile/me",
      );

      return ProfileModel
          .fromJson(
        res.data,
      );

    } catch (e) {

      throw Exception(
        "Gagal mengambil profile",
      );
    }
  }

  // =========================
  // UPDATE PROFILE
  // =========================

  Future<void>
      updateProfile({

    required String fullName,

    required String phone,

    required String address,

    required String bio,

    required String avatar,
  }) async {

    try {

      await api.put(

        "/profile/me",

        data: {

          "full_name":
              fullName,

          "phone":
              phone,

          "address":
              address,

          "bio":
              bio,

          "avatar":
              avatar,
        },
      );

    } catch (e) {

      throw Exception(
        "Gagal update profile",
      );
    }
  }
}