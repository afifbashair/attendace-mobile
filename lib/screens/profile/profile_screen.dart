import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../utils/storage_helper.dart';
import '../auth/login_screen.dart';

class ProfileScreen extends StatefulWidget {

  const ProfileScreen({
    super.key,
  });

  @override
  State<ProfileScreen> createState() =>
      _ProfileScreenState();
}

class _ProfileScreenState
    extends State<ProfileScreen> {

  // =========================
  // STATE
  // =========================

  String selectedTimezone = "WIB";

  bool biometricEnabled = false;

  File? profileImage;

  // =========================
  // INIT
  // =========================

  @override
  void initState() {

    super.initState();

    loadProfile();
  }

  // =========================
  // LOAD PROFILE
  // =========================

  Future loadProfile() async {

    final tz =
        await StorageHelper
            .getTimezone();

    final biometric =
        await StorageHelper
            .getBiometricStatus();

    final imagePath =
        await StorageHelper
            .getProfileImage();

    setState(() {

      selectedTimezone = tz;

      biometricEnabled =
          biometric;

      if (imagePath != null &&
          imagePath.isNotEmpty) {

        profileImage =
            File(imagePath);
      }
    });
  }

  // =========================
  // PICK IMAGE
  // =========================

  Future pickImage() async {

    final picker =
        ImagePicker();

    final file =
        await picker.pickImage(
      source:
          ImageSource.gallery,
    );

    if (file == null) return;

    await StorageHelper
        .saveProfileImage(
      file.path,
    );

    setState(() {

      profileImage =
          File(file.path);
    });
  }

  // =========================
  // LOGOUT
  // =========================

  Future logout() async {

    await StorageHelper
        .logout();

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(

      context,

      MaterialPageRoute(

        builder:
            (_) =>
                const LoginScreen(),
      ),

      (route) => false,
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
          "Profile",
        ),
      ),

      body: SingleChildScrollView(

        padding:
            const EdgeInsets.all(
          20,
        ),

        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment
                  .start,

          children: [

            // =====================
            // PROFILE IMAGE
            // =====================

            Center(

              child: GestureDetector(

                onTap: pickImage,

                child: CircleAvatar(

                  radius: 60,

                  backgroundImage:

                      profileImage !=
                              null

                          ? FileImage(
                              profileImage!,
                            )

                          : null,

                  child:

                      profileImage ==
                              null

                          ? const Icon(

                              Icons.person,

                              size: 60,
                            )

                          : null,
                ),
              ),
            ),

            const SizedBox(
              height: 12,
            ),

            const Center(

              child: Text(

                "Tap foto untuk mengganti",

                style: TextStyle(
                  color:
                      Colors.grey,
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            const Center(

              child: Text(

                "Smart Attendance User",

                style: TextStyle(
                  fontSize: 22,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(
              height: 40,
            ),

            // =====================
            // TIMEZONE
            // =====================

            DropdownButtonFormField<String>(

              value:
                  selectedTimezone,

              decoration:
                  const InputDecoration(

                labelText:
                    "Timezone",

                border:
                    OutlineInputBorder(),
              ),

              items: [

                "WIB",

                "WITA",

                "WIT",

                "London",
              ].map((e) {

                return DropdownMenuItem(

                  value: e,

                  child: Text(e),
                );
              }).toList(),

              onChanged: (value)
                  async {

                if (value == null) {
                  return;
                }

                setState(() {

                  selectedTimezone =
                      value;
                });

                await StorageHelper
                    .saveTimezone(
                  value,
                );
              },
            ),

            const SizedBox(
              height: 20,
            ),

            // =====================
            // BIOMETRIC
            // =====================

            Card(

              child: SwitchListTile(

                title: const Text(
                  "Login Biometric",
                ),

                subtitle:
                    const Text(
                  "Aktifkan login sidik jari / face unlock",
                ),

                value:
                    biometricEnabled,

                onChanged:
                    (value) async {

                  await StorageHelper
                      .saveBiometric(
                    value,
                  );

                  setState(() {

                    biometricEnabled =
                        value;
                  });
                },
              ),
            ),

            const SizedBox(
              height: 40,
            ),

            // =====================
            // LOGOUT
            // =====================

            SizedBox(

              width:
                  double.infinity,

              height: 50,

              child:
                  ElevatedButton.icon(

                icon: const Icon(
                  Icons.logout,
                ),

                onPressed:
                    logout,

                label: const Text(
                  "Logout",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}