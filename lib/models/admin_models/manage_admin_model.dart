// AdminUsersData (pagination + list)
class AdminUsersData {
  final List<AdminUserModel> result;
  final int totalCount;
  final int currentPage;
  final int totalPages;
  final int? previousPage;
  final int? nextPage;

  AdminUsersData({
    required this.result,
    required this.totalCount,
    required this.currentPage,
    required this.totalPages,
    this.previousPage,
    this.nextPage,
  });

  factory AdminUsersData.fromJson(Map<String, dynamic> json) {
    return AdminUsersData(
      result: (json["result"] as List? ?? [])
          .map((e) => AdminUserModel.fromJson(e))
          .toList(),
      totalCount: json["totalCount"] ?? 0,
      currentPage: json["currentPage"] ?? 1,
      totalPages: json["totalPages"] ?? 1,
      previousPage: json["previousPage"],
      nextPage: json["nextPage"],
    );
  }
}

// AdminUserModel (single admin)
class AdminUserModel {
  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final String? avatarUrl;
  final String status;
  final String code;
  final DateTime createdAt;
  final AdminRoleModel role;

  AdminUserModel({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.avatarUrl,
    required this.status,
    required this.code,
    required this.createdAt,
    required this.role,
  });

  factory AdminUserModel.fromJson(Map<String, dynamic> json) {
    return AdminUserModel(
      id: json["id"] ?? "",
      email: json["email"] ?? "",
      firstName: json["firstName"] ?? "",
      lastName: json["lastName"] ?? "",
      avatarUrl: json["avatarUrl"],
      status: json["status"] ?? "",
      code: json["code"] ?? "",
      createdAt: DateTime.parse(json["createdAt"]),
      role: AdminRoleModel.fromJson(json["role"]),
    );
  }

  // Added newly
  // Map<String, dynamic> toJson() {
  //   return {
  //     "id": id,
  //     "email": email,
  //     "firstName": firstName,
  //     "lastName": lastName,
  //     "avatarUrl": avatarUrl,
  //     "status": status,
  //     "code": code,
  //     "createdAt": createdAt.toIso8601String(),
  //     "role": role.toJson(),
  //   };
  // }

  String get fullName => "$firstName $lastName";
}

//AdminRoleModel
class AdminRoleModel {
  final String name;

  AdminRoleModel({required this.name});

  factory AdminRoleModel.fromJson(Map<String, dynamic> json) {
    return AdminRoleModel(name: json["name"] ?? "");
  }

  // Added newly
  // Map<String, dynamic> toJson() {
  //   return {"name": name};
  // }
}
