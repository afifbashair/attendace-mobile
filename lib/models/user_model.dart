class UserModel {

  final int id;

  final String email;

  final List<dynamic> roles;

  UserModel({

    required this.id,

    required this.email,

    required this.roles,
  });

  factory UserModel.fromJson(
    Map<String, dynamic> json,
  ) {

    return UserModel(

      id: json["id"],

      email:
          json["email"] ?? "",

      roles:
          json["roles"] ?? [],
    );
  }
}