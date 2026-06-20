enum UserRole {
  student,
  instructor;

  String get storageValue => switch (this) {
        UserRole.student => 'student',
        UserRole.instructor => 'instructor',
      };

  String get loginLabel => switch (this) {
        UserRole.student => 'Student',
        UserRole.instructor => 'Teacher',
      };

  static UserRole? fromStorageValue(String? value) {
    return switch (value) {
      'student' => UserRole.student,
      'instructor' => UserRole.instructor,
      _ => null,
    };
  }
}

