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
  bool obscurePassword = true;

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

      body: SafeArea(

        child: SingleChildScrollView(

          child: Padding(

            padding: const EdgeInsets.all(24),

            child: Column(

              children: [

                const SizedBox(
                  height: 40,
                ),

                // =====================
                // LOGO
                // =====================

                CircleAvatar(

                  radius: 50,

                  child: Icon(
                    Icons.location_on,
                    size: 50,
                  ),
                ),

                const SizedBox(
                  height: 20,
                ),

                const Text(

                  "Smart Attendance",

                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(
                  height: 8,
                ),

                const Text(

                  "Presensi Akademik Berbasis Lokasi",

                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(
                  height: 40,
                ),

                // =====================
                // CARD LOGIN
                // =====================

                Card(

                  elevation: 5,

                  shape:
                      RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(20),
                  ),

                  child: Padding(

                    padding:
                        const EdgeInsets.all(20),

                    child: Column(

                      children: [

                        TextField(

                          controller:
                              emailController,

                          decoration:
                              const InputDecoration(

                            labelText:
                                "Email",

                            prefixIcon:
                                Icon(Icons.email),
                          ),
                        ),

                        const SizedBox(
                          height: 20,
                        ),

                        TextField(

                          controller:
                              passwordController,

                          obscureText:
                              obscurePassword,

                          decoration:
                              InputDecoration(

                            labelText:
                                "Password",

                            prefixIcon:
                                const Icon(
                              Icons.lock,
                            ),

                            suffixIcon:
                                IconButton(

                              onPressed: () {

                                setState(() {

                                  obscurePassword =
                                      !obscurePassword;
                                });
                              },

                              icon: Icon(

                                obscurePassword

                                    ? Icons.visibility

                                    : Icons.visibility_off,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(
                          height: 30,
                        ),

                        SizedBox(

                          width:
                              double.infinity,

                          height: 55,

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

                                        "LOGIN",

                                        style: TextStyle(
                                          fontSize: 16,
                                        ),
                                      ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(
                  height: 25,
                ),

                // =====================
                // DIVIDER
                // =====================

                Row(

                  children: const [

                    Expanded(
                      child: Divider(),
                    ),

                    Padding(

                      padding:
                          EdgeInsets.symmetric(
                        horizontal: 10,
                      ),

                      child: Text(
                        "ATAU",
                      ),
                    ),

                    Expanded(
                      child: Divider(),
                    ),
                  ],
                ),

                const SizedBox(
                  height: 25,
                ),

                // =====================
                // BIOMETRIC
                // =====================

                if (biometricAvailable)

                  SizedBox(

                    width:
                        double.infinity,

                    height: 55,

                    child:
                        OutlinedButton.icon(

                      onPressed:
                          biometricLogin,

                      icon: const Icon(
                        Icons.fingerprint,
                        size: 30,
                      ),

                      label: const Text(
                        "Login dengan Fingerprint",
                      ),
                    ),
                  ),

                const SizedBox(
                  height: 30,
                ),

                const Text(

                  "Version 1.0",

                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}