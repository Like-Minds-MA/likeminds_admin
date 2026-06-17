class UserData {
  final String id;
  final String name;
  final String firstname;
  final String lastname;
  final String email;
  final String date;
  final String accountType;
  final UserStatus status;

  const UserData({
    required this.id,
    required this.name,
    required this.firstname,
    required this.lastname,
    required this.email,
    required this.date,
    required this.accountType,
    required this.status,
  });

  UserData copyWith({
    String? id,
    String? name,
    String? firstname,
    String? lastname,
    String? email,
    String? date,
    String? accountType,
    UserStatus? status,
  }) {
    return UserData(
      id: id ?? this.id,
      name: name ?? this.name,
      firstname: firstname ?? this.firstname,
      lastname: lastname ?? this.lastname,
      email: email ?? this.email,
      date: date ?? this.date,
      accountType: accountType ?? this.accountType,
      status: status ?? this.status,
    );
  }
}

enum UserStatus { completed, processing, rejected }

extension UserStatusExtension on UserStatus {
  String get displayName {
    switch (this) {
      case UserStatus.completed:
        return 'Completed';
      case UserStatus.processing:
        return 'Processing';
      case UserStatus.rejected:
        return 'Rejected';
    }
  }
}
