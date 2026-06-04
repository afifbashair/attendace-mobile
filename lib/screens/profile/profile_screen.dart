  import 'package:image_picker/image_picker.dart';
  import 'dart:io';
  import 'package:flutter/material.dart';
  import '../../models/profile_model.dart';
  import '../../services/profile_service.dart';
  import '../../utils/storage_helper.dart';

  import '../auth/login_screen.dart';
  import 'edit_profile_screen.dart';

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

    String selectedTimezone = "WIB";

    bool biometricEnabled = false;

    File? localProfileImage;

    ProfileModel? profile;

    bool isLoading = true;

    @override
    void initState() {

      super.initState();

      loadProfile();
    }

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

        localProfileImage =
            File(file.path);
      });
    }

    // =========================
    // LOAD PROFILE
    // =========================

    Future loadProfile() async {

      try {
        final imagePath =
            await StorageHelper
                .getProfileImage();
        if (imagePath != null &&
          imagePath.isNotEmpty) {

        localProfileImage =
            File(imagePath);
      }

        final data =
            await ProfileService()
                .getProfile();

        final tz =
            await StorageHelper
                .getTimezone();

        final biometric =
            await StorageHelper
                .getBiometricStatus();

        setState(() {

          profile = data;

          selectedTimezone =
              tz;

          biometricEnabled =
              biometric;

          isLoading = false;
        });

      } catch (e) {

        setState(() {

          isLoading = false;
        });

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(

          SnackBar(
            content: Text(
              e.toString(),
            ),
          ),
        );
      }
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

@override
Widget build(
  BuildContext context,
) {

  if (isLoading) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  return Scaffold(

    appBar: AppBar(
      title: const Text(
        "Profile",
      ),
    ),

    body: SingleChildScrollView(

      padding:
          const EdgeInsets.all(16),

      child: Column(

        children: [

          // =====================
          // HEADER
          // =====================

          Container(

            width: double.infinity,

            padding:
                const EdgeInsets.all(
              20,
            ),

            decoration:
                BoxDecoration(

              color:
                  Theme.of(context)
                      .primaryColor,

              borderRadius:
                  BorderRadius.circular(
                20,
              ),
            ),

            child: Column(

              children: [

                GestureDetector(

                  onTap: pickImage,

                  child: CircleAvatar(

                    radius: 55,

                    backgroundImage:

                        localProfileImage !=
                                null

                            ? FileImage(
                                localProfileImage!,
                              )

                            : profile !=
                                        null &&
                                    profile!
                                        .avatar
                                        .isNotEmpty

                                ? NetworkImage(
                                    profile!
                                        .avatar,
                                  )

                                : null,

                    child:

                        localProfileImage ==
                                    null &&
                                (profile ==
                                        null ||
                                    profile!
                                        .avatar
                                        .isEmpty)

                            ? const Icon(
                                Icons.person,
                                size: 60,
                                color:
                                    Colors.white,
                              )

                            : null,
                  ),
                ),

                const SizedBox(
                  height: 12,
                ),

                Text(

                  profile?.fullName ??
                      "User",

                  style:
                      const TextStyle(

                    color:
                        Colors.white,

                    fontSize: 22,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(
                  height: 6,
                ),

                Text(

                  profile?.email ?? "",

                  style:
                      const TextStyle(
                    color:
                        Colors.white70,
                  ),
                ),

                const SizedBox(
                  height: 8,
                ),

                const Text(

                  "Tap foto untuk mengganti",

                  style: TextStyle(
                    color:
                        Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(
            height: 20,
          ),

          // =====================
          // PROFILE INFO
          // =====================

          Card(

            shape:
                RoundedRectangleBorder(

              borderRadius:
                  BorderRadius.circular(
                16,
              ),
            ),

            child: Column(

              children: [

                ListTile(

                  leading:
                      const Icon(
                    Icons.phone,
                  ),

                  title:
                      const Text(
                    "Phone",
                  ),

                  subtitle:
                      Text(
                    profile?.phone ??
                        "-",
                  ),
                ),

                const Divider(
                  height: 1,
                ),

                ListTile(

                  leading:
                      const Icon(
                    Icons.location_on,
                  ),

                  title:
                      const Text(
                    "Address",
                  ),

                  subtitle:
                      Text(
                    profile?.address ??
                        "-",
                  ),
                ),

                const Divider(
                  height: 1,
                ),

                ListTile(

                  leading:
                      const Icon(
                    Icons.info,
                  ),

                  title:
                      const Text(
                    "Bio",
                  ),

                  subtitle:
                      Text(
                    profile?.bio ??
                        "-",
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(
            height: 16,
          ),

          // =====================
          // EDIT PROFILE
          // =====================

          SizedBox(

            width:
                double.infinity,

            height: 50,

            child:
                ElevatedButton.icon(

              icon: const Icon(
                Icons.edit,
              ),

              label: const Text(
                "Edit Profile",
              ),

              onPressed:
                  () async {

                await Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder:
                        (_) =>
                            EditProfileScreen(
                      profile:
                          profile!,
                    ),
                  ),
                );

                loadProfile();
              },
            ),
          ),

          const SizedBox(
            height: 20,
          ),

          // =====================
          // SETTINGS
          // =====================

          Card(

            shape:
                RoundedRectangleBorder(

              borderRadius:
                  BorderRadius.circular(
                16,
              ),
            ),

            child: Padding(

              padding:
                  const EdgeInsets.all(
                16,
              ),

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                children: [

                  const Text(

                    "Pengaturan",

                    style: TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 16,
                  ),

                  DropdownButtonFormField<
                      String>(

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

                        child:
                            Text(e),
                      );
                    }).toList(),

                    onChanged:
                        (value) async {

                      if (value ==
                          null) return;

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
                    height: 16,
                  ),

                  SwitchListTile(

                    contentPadding:
                        EdgeInsets.zero,

                    title:
                        const Text(
                      "Login Biometric",
                    ),

                    subtitle:
                        const Text(
                      "Aktifkan sidik jari / face unlock",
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
                ],
              ),
            ),
          ),

          const SizedBox(
            height: 24,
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

              label: const Text(
                "Logout",
              ),

              onPressed:
                  logout,
            ),
          ),
        ],
      ),
    ),
  );
}
  }