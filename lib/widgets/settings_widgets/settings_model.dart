class SettingsData {
  final bool emailNotifications;
  final bool pushNotifications;
  final bool smsNotifications;
  final bool twoFactorAuth;
  final bool sessionTimeout;
  final bool dataSharing;
  final bool analytics;
  final bool marketing;
  final String language;
  final String timezone;
  final String dateFormat;
  final String currency;

  const SettingsData({
    this.emailNotifications = true,
    this.pushNotifications = true,
    this.smsNotifications = false,
    this.twoFactorAuth = false,
    this.sessionTimeout = true,
    this.dataSharing = false,
    this.analytics = true,
    this.marketing = false,
    this.language = 'English',
    this.timezone = 'UTC-5',
    this.dateFormat = 'MM/DD/YYYY',
    this.currency = 'USD',
  });

  SettingsData copyWith({
    bool? emailNotifications,
    bool? pushNotifications,
    bool? smsNotifications,
    bool? twoFactorAuth,
    bool? sessionTimeout,
    bool? dataSharing,
    bool? analytics,
    bool? marketing,
    String? language,
    String? timezone,
    String? dateFormat,
    String? currency,
  }) {
    return SettingsData(
      emailNotifications: emailNotifications ?? this.emailNotifications,
      pushNotifications: pushNotifications ?? this.pushNotifications,
      smsNotifications: smsNotifications ?? this.smsNotifications,
      twoFactorAuth: twoFactorAuth ?? this.twoFactorAuth,
      sessionTimeout: sessionTimeout ?? this.sessionTimeout,
      dataSharing: dataSharing ?? this.dataSharing,
      analytics: analytics ?? this.analytics,
      marketing: marketing ?? this.marketing,
      language: language ?? this.language,
      timezone: timezone ?? this.timezone,
      dateFormat: dateFormat ?? this.dateFormat,
      currency: currency ?? this.currency,
    );
  }
}

enum SettingsCategory { notifications, security, privacy, preferences }

extension SettingsCategoryExtension on SettingsCategory {
  String get displayName {
    switch (this) {
      case SettingsCategory.notifications:
        return 'Notifications';
      case SettingsCategory.security:
        return 'Security';
      case SettingsCategory.privacy:
        return 'Privacy';
      case SettingsCategory.preferences:
        return 'Preferences';
    }
  }

  String get description {
    switch (this) {
      case SettingsCategory.notifications:
        return 'Configure your notification preferences';
      case SettingsCategory.security:
        return 'Manage your security settings';
      case SettingsCategory.privacy:
        return 'Control your privacy preferences';
      case SettingsCategory.preferences:
        return 'Customize your app experience';
    }
  }
}
