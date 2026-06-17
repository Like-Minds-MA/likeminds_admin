import 'permission_model.dart';

class RoleModel {
  final String id;
  final String name;
  final List<PermissionModel> permissions;

  RoleModel({required this.id, required this.name, required this.permissions});

  factory RoleModel.fromJson(Map<String, dynamic> json) {
    return RoleModel(
      id: json["id"],
      name: json["name"],
      permissions: (json["permissions"] as List)
          .map((e) => PermissionModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "permissions": permissions.map((e) => e.toJson()).toList(),
  };
}
