import 'package:flutter/material.dart';
import '../../services/auth_service.dart';
import '../../services/biometric_service.dart';
import '../../utils/storage_helper.dart';
import '../home/home_screen.dart';

class LoginScreen
    extends StatefulWidget {

  const LoginScreen({
    super.key,
  });

  @override
  State<LoginScreen>
      createState() =>
          _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  // =========================
  // STATE
  // =========================

  bool biometricAvailable =
      false;

  bool isLoading = false;

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  // =========================
  // INIT
  // =========================

  @override
  void initState() {

    super.initState();

    checkBiometric();
  }

  // =========================
  // CHECK BIOMETRIC
  // =========================

  Future checkBiometric()
      async {

    final available =
        await BiometricService()
            .isBiometricAvailable();

    setState(() {

      biometricAvailable =
          available;
    });
  }

  // =========================
  // LOGIN EMAIL PASSWORD
  // =========================

  Future handleLogin()
      async {

    setState(() {
      isLoading = true;
    });

    try {

      final user =
          await AuthService()
              .login(

        emailController.text,

        passwordController.text,
      );

      // SAVE BIOMETRIC STATUS
      await StorageHelper
          .saveBiometric(true);

      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(

        SnackBar(
          content: Text(
            "Selamat datang ${user?.email}",
          ),
        ),
      );

      Navigator.pushReplacement(

        context,

        MaterialPageRoute(

          builder:
              (_) =>
                  const HomeScreen(),
        ),
      );

    } catch (e) {

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(

        SnackBar(
          content: Text(
            e.toString(),
          ),
        ),
      );

    } finally {

      setState(() {
        isLoading = false;
      });
    }
  }

  // =========================
  // LOGIN BIOMETRIC
  // =========================

  Future biometricLogin()
      async {

    final token =
        await StorageHelper
            .getToken();

    if (token == null) {

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(

        const SnackBar(

          content: Text(
            "Belum pernah login",
          ),
        ),
      );

      return;
    }

    final success =
        await BiometricService()
            .authenticate();

    if (!success) return;

    if (!mounted) return;

    Navigator.pushReplacement(

      context,

      MaterialPageRoute(

        builder:
            (_) =>
                const HomeScreen(),
      ),
    );
  }

  // =========================
  // UI
  // =========================

  @override
  Widget build(
    BuildContext context,
  ) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Login",
        ),
      ),

      body: Padding(

        padding:
            const EdgeInsets.all(
          20,
        ),

        child: Column(

          children: [

            // =====================
            // EMAIL
            // =====================

            TextField(

              controller:
                  emailController,

              decoration:
                  const InputDecoration(
                labelText:
                    "Email",
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            // =====================
            // PASSWORD
            // =====================

            TextField(

              controller:
                  passwordController,

              obscureText: true,

              decoration:
                  const InputDecoration(
                labelText:
                    "Password",
              ),
            ),

            const SizedBox(
              height: 30,
            ),

            // =====================
            // LOGIN BUTTON
            // =====================

            SizedBox(

              width:
                  double.infinity,

              height: 50,

              child:
                  ElevatedButton(

                onPressed:
                    isLoading
                        ? null
                        : handleLogin,

                child:
                    isLoading

                        ? const CircularProgressIndicator()

                        : const Text(
                            "Login",
                          ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            // =====================
            // BIOMETRIC LOGIN
            // =====================

            if (biometricAvailable)

              SizedBox(

                width:
                    double.infinity,

                height: 50,

                child:
                    ElevatedButton.icon(

                  onPressed:
                      biometricLogin,

                  icon: const Icon(
                    Icons.fingerprint,
                  ),

                  label: const Text(
                    "Login Fingerprint",
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}