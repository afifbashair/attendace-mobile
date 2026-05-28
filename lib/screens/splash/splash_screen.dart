import 'dart:async';

import 'package:flutter/material.dart';

import '../../utils/storage_helper.dart';

import '../auth/login_screen.dart';

import '../home/home_screen.dart';
import 'package:smart_attendance_mobile/services/biometric_service.dart';

class SplashScreen
    extends StatefulWidget {

  const SplashScreen({
    super.key,
  });

  @override
  State<SplashScreen>
      createState() =>
          _SplashScreenState();
}

class _SplashScreenState
    extends State<SplashScreen> {

  @override
  void initState() {

    super.initState();

    checkLogin();
  }

  // =========================
  // CHECK SESSION
  // =========================

  Future checkLogin() async {

    final token =
        await StorageHelper
            .getToken();

    final biometricEnabled =
        await StorageHelper
            .getBiometricStatus();

    if (token != null &&
        biometricEnabled) {

      final success =
          await BiometricService()
              .authenticate();

      if (!success) {

        Navigator.pushReplacement(

          context,

          MaterialPageRoute(

            builder:
                (_) =>
                    const LoginScreen(),
          ),
        );

        return;
      }
    }

  Timer(

    const Duration(seconds: 2),

    () {

      Navigator.pushReplacement(

        context,

        MaterialPageRoute(

          builder:
              (_) =>

                  token != null

                      ? const HomeScreen()

                      : const LoginScreen(),
        ),
      );
    },
  );
}

  @override
  Widget build(
    BuildContext context,
  ) {

    return const Scaffold(

      body: Center(

        child: Text(

          "Smart Attendance",

          style: TextStyle(
            fontSize: 28,
            fontWeight:
                FontWeight.bold,
          ),
        ),
      ),
    );
  }
}