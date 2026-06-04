class ProfileModel {

  final String email;

  final String fullName;

  final String phone;

  final String address;

  final String bio;

  final String avatar;

  ProfileModel({

    required this.email,

    required this.fullName,

    required this.phone,

    required this.address,

    required this.bio,

    required this.avatar,
  });

  factory ProfileModel.fromJson(
    Map<String, dynamic> json,
  ) {

    final profile =
        json["profile"] ?? {};

    return ProfileModel(

      email:
          json["email"] ?? "",

      fullName:
          profile["full_name"] ?? "",

      phone:
          profile["phone"] ?? "",

      address:
          profile["address"] ?? "",

      bio:
          profile["bio"] ?? "",

      avatar:
          profile["avatar"] ?? "",
    );
  }
}