class PermissionModel {
  final String id;
  final String name;
  final String key;

  PermissionModel({required this.id, required this.name, required this.key});

  factory PermissionModel.fromJson(Map<String, dynamic> json) {
    return PermissionModel(
      id: json["id"],
      name: json["name"],
      key: json["key"],
    );
  }

  Map<String, dynamic> toJson() => {"id": id, "name": name, "key": key};
}
