class PermissionModel {
  final String id;
  final String name;
  final String key;
  final String description;
  final bool isActive;

  PermissionModel({
    required this.id,
    required this.name,
    required this.key,
    required this.description,
    required this.isActive,
  });

  factory PermissionModel.fromJson(Map<String, dynamic> json) {
    return PermissionModel(
      id: json["id"],
      name: json["name"],
      key: json["key"],
      description: json["description"],
      isActive: json["isActive"],
    );
  }
}
