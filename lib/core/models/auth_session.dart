import '../enums/user_role.dart';

class AuthSession {
  const AuthSession({
    required this.token,
    required this.role,
  });

  final String token;
  final UserRole role;

  bool get isAuthenticated => token.isNotEmpty;
}

