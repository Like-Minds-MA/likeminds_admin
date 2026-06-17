import 'permission_model.dart';

class PermissionModuleModel {
  final String id;
  final String name;
  final String slug;
  final String description;
  final bool isActive;
  final List<PermissionModel> permissions;

  PermissionModuleModel({
    required this.id,
    required this.name,
    required this.slug,
    required this.description,
    required this.isActive,
    required this.permissions,
  });

  factory PermissionModuleModel.fromJson(Map<String, dynamic> json) {
    return PermissionModuleModel(
      id: json["id"],
      name: json["name"],
      slug: json["slug"],
      description: json["description"],
      isActive: json["isActive"],
      permissions: (json["permissions"] as List)
          .map((e) => PermissionModel.fromJson(e))
          .toList(),
    );
  }
}
