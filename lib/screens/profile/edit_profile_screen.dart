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
    }
  }

  @override
  Widget build(
    BuildContext context,
  ) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Edit Profile",
        ),
      ),

      body: SingleChildScrollView(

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
                  const InputDecoration(
                labelText:
                    "Nama Lengkap",
              ),
            ),

            const SizedBox(
              height: 16,
            ),

            TextField(
              controller:
                  phoneController,
              decoration:
                  const InputDecoration(
                labelText:
                    "Telepon",
              ),
            ),

            const SizedBox(
              height: 16,
            ),

            TextField(
              controller:
                  addressController,
              decoration:
                  const InputDecoration(
                labelText:
                    "Alamat",
              ),
            ),

            const SizedBox(
              height: 16,
            ),

            TextField(
              controller:
                  bioController,
              maxLines: 3,
              decoration:
                  const InputDecoration(
                labelText:
                    "Bio",
              ),
            ),

            const SizedBox(
              height: 30,
            ),

            SizedBox(

              width:
                  double.infinity,

              child:
                  ElevatedButton(

                onPressed:
                    saveProfile,

                child:
                    const Text(
                  "Simpan",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}