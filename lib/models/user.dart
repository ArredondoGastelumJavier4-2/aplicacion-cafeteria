class UserModel {
  final int id;
  final String email;
  final bool isStaff;

  UserModel({
    required this.id,
    required this.email,
    required this.isStaff,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["user_id"],
      email: json["email"],
      isStaff: json["is_staff"],
    );
  }
}
