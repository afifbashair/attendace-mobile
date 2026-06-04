import 'package:shared_preferences/shared_preferences.dart';

class StorageHelper {

  // =========================
  // SAVE TOKEN
  // =========================

  static Future saveToken(
    String token,
  ) async {

    final prefs =
        await SharedPreferences
            .getInstance();

    await prefs.setString(
      "token",
      token,
    );
  }

  // =========================
  // GET TOKEN
  // =========================

  static Future<String?>
      getToken() async {

    final prefs =
        await SharedPreferences
            .getInstance();

    return prefs.getString(
      "token",
    );
  }

  // =========================
  // REMOVE TOKEN
  // =========================

  static Future logout()
      async {

    final prefs =
        await SharedPreferences
            .getInstance();

    await prefs.remove(
      "token",
    );
  }

  static const biometricKey =
    "biometric_enabled";

  // =========================
  // SAVE BIOMETRIC STATUS
  // =========================

  static Future saveBiometric(
    bool value,
  ) async {

    final prefs =
        await SharedPreferences
            .getInstance();

    await prefs.setBool(
      biometricKey,
      value,
    );
  }

  // =========================
  // GET BIOMETRIC STATUS
  // =========================

  static Future<bool>
      getBiometricStatus()
      async {

    final prefs =
        await SharedPreferences
            .getInstance();

    return prefs.getBool(
          biometricKey,
        ) ??
        false;
  }

  static const timezoneKey =
    "timezone";
  // =========================
// SAVE TIMEZONE
// =========================

static Future saveTimezone(
  String timezone,
) async {

  final prefs =
      await SharedPreferences
          .getInstance();

  await prefs.setString(
    timezoneKey,
    timezone,
  );
}

// =========================
// GET TIMEZONE
// =========================

static Future<String>
    getTimezone()
    async {

  final prefs =
      await SharedPreferences
          .getInstance();

  return prefs.getString(
        timezoneKey,
      ) ??
      "WIB";
}
static Future saveProfileImage(
  String path,
) async {

  final prefs =
      await SharedPreferences
          .getInstance();

  await prefs.setString(
    "profile_image",
    path,
  );
}

static Future<String?>
    getProfileImage()
    async {

  final prefs =
      await SharedPreferences
          .getInstance();

  return prefs.getString(
    "profile_image",
  );
}


}

