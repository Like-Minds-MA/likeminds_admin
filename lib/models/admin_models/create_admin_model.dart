class CreateAdminModel {
  final String code;
  final String phoneNumber;
  final String email;
  final String firstName;
  final String lastName;
  final String avatarUrl;
  final String roleId;

  CreateAdminModel({
    required this.code,
    required this.phoneNumber,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.avatarUrl,
    required this.roleId,
  });

  factory CreateAdminModel.fromJson(Map<String, dynamic> json) {
    return CreateAdminModel(
      code: 'code',
      phoneNumber: 'phoneNumber',
      email: json["email"],
      firstName: json["firstName"] ?? "",
      lastName: json["lastName"] ?? "",
      avatarUrl: json["avatarUrl"],
      roleId: json["roleId"],
    );
  }

  Map<String, dynamic> toJson() => {
    'code': code,
    'phoneNumber': phoneNumber,
    'email': email,
    'firstName': firstName,
    'lastName': lastName,
    'avatarUrl': avatarUrl,
    'role': roleId,
  };
}

// Creating the  Admin Role
class CreateAdminRoleModel {
  final String id;
  final String name;
  final String description;

  CreateAdminRoleModel({
    required this.name,
    required this.description,
    required this.id,
  });

  factory CreateAdminRoleModel.fromJson(Map<String, dynamic> json) {
    return CreateAdminRoleModel(
      name: 'name',
      description: 'description',
      id: 'id',
    );
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'description': description,
    'id': id,
  };
}

// Get all Admin Roles
class AllAdminRoleModel {
  final String id;
  final String name;
  final String description;

  AllAdminRoleModel({
    required this.id,
    required this.name,
    required this.description,
  });

  factory AllAdminRoleModel.fromJson(Map<String, dynamic> json) {
    return AllAdminRoleModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
    );
  }
}
