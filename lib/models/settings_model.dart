class AdminSettingModel {
  final String id;
  final String adminId;
  final String appearance;
  final String language;
  final bool twoFactorAuthEnabled;
  final bool pushNotificationsEnabled;
  final bool emailNotificationsEnabled;
  final DateTime createdAt;
  final DateTime updatedAt;

  AdminSettingModel({
    required this.id,
    required this.adminId,
    required this.appearance,
    required this.language,
    required this.twoFactorAuthEnabled,
    required this.pushNotificationsEnabled,
    required this.emailNotificationsEnabled,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AdminSettingModel.fromJson(Map<String, dynamic> json) {
    return AdminSettingModel(
      id: json["id"],
      adminId: json["adminId"],
      appearance: json["appearance"] ?? "",
      language: json["language"] ?? "",
      twoFactorAuthEnabled: json["twoFactorAuthEnabled"] ?? false,
      pushNotificationsEnabled: json["pushNotificationsEnabled"] ?? false,
      emailNotificationsEnabled: json["emailNotificationsEnabled"] ?? false,
      createdAt: DateTime.parse(json["createdAt"]),
      updatedAt: DateTime.parse(json["updatedAt"]),
    );
  }

  AdminSettingModel copyWith({
    String? appearance,
    String? language,
    bool? twoFactorAuthEnabled,
    bool? pushNotificationsEnabled,
    bool? emailNotificationsEnabled,
  }) {
    return AdminSettingModel(
      id: id,
      adminId: adminId,
      appearance: appearance ?? this.appearance,
      language: language ?? this.language,
      twoFactorAuthEnabled: twoFactorAuthEnabled ?? this.twoFactorAuthEnabled,
      pushNotificationsEnabled:
          pushNotificationsEnabled ?? this.pushNotificationsEnabled,
      emailNotificationsEnabled:
          emailNotificationsEnabled ?? this.emailNotificationsEnabled,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "appearance": appearance,
      "language": language,
      "twoFactorAuthEnabled": twoFactorAuthEnabled,
      "pushNotificationsEnabled": pushNotificationsEnabled,
      "emailNotificationsEnabled": emailNotificationsEnabled,
    };
  }
}
