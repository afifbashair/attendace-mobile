import 'package:flutter/material.dart';

import '../../models/profile_model.dart';
import '../../services/profile_service.dart';

class EditProfileScreen
    extends StatefulWidget {

  final ProfileModel profile;

  const EditProfileScreen({

    super.key,

    required this.profile,
  });

  @override
  State<EditProfileScreen>
      createState() =>
          _EditProfileScreenState();
}

class _EditProfileScreenState
    extends State<EditProfileScreen> {

  late TextEditingController
      fullNameController;

  late TextEditingController
      phoneController;

  late TextEditingController
      addressController;

  late TextEditingController
      bioController;

  bool isLoading = false;

  @override
  void initState() {

    super.initState();

    fullNameController =
        TextEditingController(
      text:
          widget.profile.fullName,
    );

    phoneController =
        TextEditingController(
      text:
          widget.profile.phone,
    );

    addressController =
        TextEditingController(
      text:
          widget.profile.address,
    );

    bioController =
        TextEditingController(
      text:
          widget.profile.bio,
    );
  }

  Future saveProfile()
  async {

    try {

      setState(() {
        isLoading = true;
      });

      await ProfileService()
          .updateProfile(

        fullName:
            fullNameController.text,

        phone:
            phoneController.text,

        address:
            addressController.text,

        bio:
            bioController.text,

        avatar:
            widget.profile.avatar,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(

        const SnackBar(

          content: Text(
            "Profile berhasil diupdate",
          ),
        ),
      );

      Navigator.pop(
        context,
      );

    } catch (e) {

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(

        SnackBar(
          content:
              Text(e.toString()),
        ),
      );

    } finally {

      if (mounted) {

        setState(() {
          isLoading = false;
        });
      }
    }
  }

  InputDecoration inputDecoration(
    String label,
  ) {

    return InputDecoration(

      labelText: label,

      filled: true,

      fillColor:
          Colors.grey.shade100,

      border:
          OutlineInputBorder(

        borderRadius:
            BorderRadius.circular(
          16,
        ),

        borderSide:
            BorderSide.none,
      ),
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {

    return Scaffold(

      body: Column(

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
                  const BorderRadius.only(

                bottomLeft:
                    Radius.circular(
                  24,
                ),

                bottomRight:
                    Radius.circular(
                  24,
                ),
              ),
            ),

            child: SafeArea(

              bottom: false,

              child: Row(

                children: [

                  IconButton(

                    onPressed: () {

                      Navigator.pop(
                        context,
                      );
                    },

                    icon:
                        const Icon(

                      Icons.arrow_back,

                      color:
                          Colors.white,
                    ),
                  ),

                  const Expanded(

                    child: Text(

                      "Edit Profile",

                      style:
                          TextStyle(

                        color:
                            Colors.white,

                        fontSize:
                            26,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Expanded(

            child:
                SingleChildScrollView(

              padding:
                  const EdgeInsets.all(
                16,
              ),

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  const Text(

                    "Informasi Profil",

                    style: TextStyle(

                      fontSize: 18,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 12,
                  ),

                  Card(

                    elevation: 4,

                    shape:
                        RoundedRectangleBorder(

                      borderRadius:
                          BorderRadius.circular(
                        20,
                      ),
                    ),

                    child: Padding(

                      padding:
                          const EdgeInsets.all(
                        16,
                      ),

                      child: Column(

                        children: [

                          TextField(

                            controller:
                                fullNameController,

                            decoration:
                                inputDecoration(
                              "Nama Lengkap",
                            ),
                          ),

                          const SizedBox(
                            height: 16,
                          ),

                          TextField(

                            controller:
                                phoneController,

                            keyboardType:
                                TextInputType.phone,

                            decoration:
                                inputDecoration(
                              "Telepon",
                            ),
                          ),

                          const SizedBox(
                            height: 16,
                          ),

                          TextField(

                            controller:
                                addressController,

                            maxLines: 2,

                            decoration:
                                inputDecoration(
                              "Alamat",
                            ),
                          ),

                          const SizedBox(
                            height: 16,
                          ),

                          TextField(

                            controller:
                                bioController,

                            maxLines: 4,

                            decoration:
                                inputDecoration(
                              "Bio",
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(
                    height: 24,
                  ),

                  SizedBox(

                    width:
                        double.infinity,

                    height: 50,

                    child:
                        ElevatedButton.icon(

                      onPressed:

                          isLoading
                              ? null
                              : saveProfile,

                      icon:
                          isLoading

                              ? const SizedBox(

                                  width: 18,

                                  height: 18,

                                  child:
                                      CircularProgressIndicator(
                                    strokeWidth:
                                        2,
                                  ),
                                )

                              : const Icon(
                                  Icons.save,
                                ),

                      label: Text(

                        isLoading

                            ? "Menyimpan..."

                            : "Simpan Perubahan",
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}