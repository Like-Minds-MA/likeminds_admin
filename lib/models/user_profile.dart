class UserProfile {
  final String name;
  final String email;
  final String phone;
  final String location;
  final String joinDate;
  final String lastActive;
  final String profileImage;
  final bool isVerified;
  final bool isPremium;

  const UserProfile({
    required this.name,
    required this.email,
    required this.phone,
    required this.location,
    required this.joinDate,
    required this.lastActive,
    required this.profileImage,
    this.isVerified = false,
    this.isPremium = false,
  });

  UserProfile copyWith({
    String? name,
    String? email,
    String? phone,
    String? location,
    String? joinDate,
    String? lastActive,
    String? profileImage,
    bool? isVerified,
    bool? isPremium,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      location: location ?? this.location,
      joinDate: joinDate ?? this.joinDate,
      lastActive: lastActive ?? this.lastActive,
      profileImage: profileImage ?? this.profileImage,
      isVerified: isVerified ?? this.isVerified,
      isPremium: isPremium ?? this.isPremium,
    );
  }
}

class DocumentInfo {
  final String documentType;
  final String status;
  final String uploadDate;
  final String expiryDate;

  const DocumentInfo({
    required this.documentType,
    required this.status,
    required this.uploadDate,
    required this.expiryDate,
  });
}

enum ProfileTab {
  personalInfo,
  documents,
  accountAccess,
  profile,
  payment,
  roseSent,
  reportsBlocked,
}

extension ProfileTabExtension on ProfileTab {
  String get displayName {
    switch (this) {
      case ProfileTab.personalInfo:
        return 'Personal Information';
      case ProfileTab.documents:
        return 'More Info Document';
      case ProfileTab.accountAccess:
        return 'Account Access';
      case ProfileTab.profile:
        return 'Profile';
      case ProfileTab.payment:
        return 'Payment';
      case ProfileTab.roseSent:
        return 'Rose Sent';
      case ProfileTab.reportsBlocked:
        return 'Reports/Blocked';
    }
  }

  int get index {
    switch (this) {
      case ProfileTab.personalInfo:
        return 0;
      case ProfileTab.documents:
        return 1;
      case ProfileTab.accountAccess:
        return 2;
      case ProfileTab.profile:
        return 3;
      case ProfileTab.payment:
        return 4;
      case ProfileTab.roseSent:
        return 5;
      case ProfileTab.reportsBlocked:
        return 6;
    }
  }
}
