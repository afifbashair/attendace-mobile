import 'package:local_auth/local_auth.dart';

class BiometricService {

  final LocalAuthentication
      auth =
      LocalAuthentication();

  // =========================
  // CHECK SUPPORT
  // =========================

  // Future<bool>
  //     isBiometricAvailable()
  //     async {

  //   final canCheck =
  //       await auth
  //           .canCheckBiometrics;

  //   final isSupported =
  //       await auth
  //           .isDeviceSupported();

  //   return canCheck &&
  //       isSupported;
  // }

  Future<bool>
    isBiometricAvailable()
    async {

  final canCheck =
      await auth
          .canCheckBiometrics;

  final isSupported =
      await auth
          .isDeviceSupported();

  final biometrics =
      await auth
          .getAvailableBiometrics();

  print(
      "canCheckBiometrics = $canCheck");

  print(
      "isDeviceSupported = $isSupported");

  print(
      "availableBiometrics = $biometrics");

  return canCheck &&
      isSupported;
}

  // =========================
  // AUTHENTICATE
  // =========================

  Future<bool>
      authenticate()
      async {

    try {

      return await auth
          .authenticate(

        localizedReason:
            "Login menggunakan fingerprint",

        options:
            const AuthenticationOptions(

          biometricOnly:
              true,

          stickyAuth:
              true,
        ),
      );

    } catch (e) {

      return false;
    }
  }
}

// Future<bool>
//     isBiometricAvailable()
//     async {

//   final canCheck =
//       await auth
//           .canCheckBiometrics;

//   final isSupported =
//       await auth
//           .isDeviceSupported();

//   final biometrics =
//       await auth
//           .getAvailableBiometrics();

//   print(
//       "canCheckBiometrics = $canCheck");

//   print(
//       "isDeviceSupported = $isSupported");

//   print(
//       "availableBiometrics = $biometrics");

//   return canCheck &&
//       isSupported;
// }