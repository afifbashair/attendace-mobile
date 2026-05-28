import 'package:flutter/material.dart';

import '../../utils/storage_helper.dart';

import '../auth/login_screen.dart';

class ProfileScreen
    extends StatefulWidget {

  const ProfileScreen({
    super.key,
  });

  @override
  State<ProfileScreen>
      createState() =>
          _ProfileScreenState();
}

class _ProfileScreenState
    extends State<ProfileScreen> {

  // =========================
  // STATE
  // =========================

  String selectedTimezone =
      "WIB";

  // =========================
  // INIT
  // =========================

  @override
  void initState() {

    super.initState();

    loadTimezone();
  }

  // =========================
  // LOAD TIMEZONE
  // =========================

  Future loadTimezone()
      async {

    final tz =
        await StorageHelper
            .getTimezone();

    setState(() {

      selectedTimezone =
          tz;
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

      body: Padding(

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
            // PROFILE
            // =====================

            const Center(

              child: CircleAvatar(

                radius: 50,

                child: Icon(
                  Icons.person,
                  size: 50,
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
                  fontSize: 20,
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

            DropdownButtonFormField(

              value: selectedTimezone,

              decoration:
                  const InputDecoration(
                labelText:
                    "Timezone",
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

                setState(() {

                  selectedTimezone =
                      value!;
                });

                await StorageHelper
                    .saveTimezone(
                  value!,
                );
              },
            ),

            const SizedBox(
              height: 40,
            ),

            // =====================
            // LOGOUT BUTTON
            // =====================

            SizedBox(

              width:
                  double.infinity,

              height: 50,

              child:
                  ElevatedButton(

                onPressed:
                    logout,

                child: const Text(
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