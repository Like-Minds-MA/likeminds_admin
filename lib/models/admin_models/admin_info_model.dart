import 'role_model.dart';

class AdminModel {
  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final String status;
  final RoleModel role;

  AdminModel({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.status,
    required this.role,
  });

  factory AdminModel.fromJson(Map<String, dynamic> json) {
    return AdminModel(
      id: json["id"],
      email: json["email"],
      firstName: json["firstName"] ?? "",
      lastName: json["lastName"] ?? "",
      status: json["status"],
      role: RoleModel.fromJson(json["role"]),
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "email": email,
    "firstName": firstName,
    "lastName": lastName,
    "status": status,
    "role": role.toJson(),
  };
}

class LoginResponse {
  final bool success;
  final bool requires2FA;
  final String message;
  final AdminModel? admin;

  LoginResponse({
    required this.success,
    required this.requires2FA,
    required this.message,
    this.admin,
  });
}

class MessageTrapper {
  final bool success;
  final String message;
  final AdminModel? admin;

  MessageTrapper({required this.success, required this.message, this.admin});
}
