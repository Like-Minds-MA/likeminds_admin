class AdminData {
  final String email;
  final String firstName;
  final String lastName;
  final String avatarUrl;
  final String phoneNumber;
  final String code;

  const AdminData({
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.avatarUrl,
    required this.phoneNumber,
    required this.code,
  });

  AdminData copyWith({
    String? email,
    String? firstName,
    String? lastName,
    String? avatarUrl,
    String? phoneNumber,
    String? code,
  }) {
    return AdminData(
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      code: code ?? this.code,
    );
  }
}

enum AdminRole { superAdmin, admin, moderator, editor }

extension AdminRoleExtension on AdminRole {
  String get displayName {
    switch (this) {
      case AdminRole.superAdmin:
        return 'Super Admin';
      case AdminRole.admin:
        return 'Admin';
      case AdminRole.moderator:
        return 'Moderator';
      case AdminRole.editor:
        return 'Editor';
    }
  }
}

enum AdminPermission {
  users,
  content,
  analytics,
  settings,
  reports,
  notifications,
  payments,
  support,
}

extension AdminPermissionExtension on AdminPermission {
  String get displayName {
    switch (this) {
      case AdminPermission.users:
        return 'Users';
      case AdminPermission.content:
        return 'Content';
      case AdminPermission.analytics:
        return 'Analytics';
      case AdminPermission.settings:
        return 'Settings';
      case AdminPermission.reports:
        return 'Reports';
      case AdminPermission.notifications:
        return 'Notifications';
      case AdminPermission.payments:
        return 'Payments';
      case AdminPermission.support:
        return 'Support';
    }
  }

  String get description {
    switch (this) {
      case AdminPermission.users:
        return 'Manage user accounts and profiles';
      case AdminPermission.content:
        return 'Create and manage content';
      case AdminPermission.analytics:
        return 'View analytics and insights';
      case AdminPermission.settings:
        return 'Configure system settings';
      case AdminPermission.reports:
        return 'Generate and view reports';
      case AdminPermission.notifications:
        return 'Send notifications';
      case AdminPermission.payments:
        return 'Manage payments and billing';
      case AdminPermission.support:
        return 'Handle customer support';
    }
  }
}
