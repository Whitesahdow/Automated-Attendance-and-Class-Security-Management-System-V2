import '../core/constants/api_constants.dart';
import '../core/enums/user_role.dart';
import '../core/errors/app_exception.dart';
import '../core/models/auth_session.dart';
import '../core/network/api_client.dart';
import 'token_storage_service.dart';

class AuthService {
  AuthService(this._apiClient, this._tokenStorage);

  final ApiClient _apiClient;
  final TokenStorageService _tokenStorage;

  Future<AuthSession?> currentSession() async {
    final token = await _tokenStorage.readToken();
    final role = await _tokenStorage.readRole();
    if (token == null || token.isEmpty || role == null) {
      return null;
    }
    return AuthSession(token: token, role: role);
  }

  Future<AuthSession> login({
    required UserRole role,
    required String email,
    required String password,
  }) async {
    final path = switch (role) {
      UserRole.student => ApiConstants.studentLogin,
      UserRole.instructor => ApiConstants.instructorLogin,
    };

    final session = await _apiClient.post<AuthSession>(
      path,
      body: {
        'email': email,
        'password': password,
      },
      parser: (json) => _parseLoginResponse(json, role),
    );

    await _tokenStorage.saveSession(token: session.token, role: role);
    return session;
  }

  Future<void> logout() async {
    final role = await _tokenStorage.readRole();
    if (role != null) {
      final path = switch (role) {
        UserRole.student => ApiConstants.studentLogout,
        UserRole.instructor => ApiConstants.instructorLogout,
      };

      try {
        await _apiClient.post<void>(
          path,
          parser: (_) {},
        );
      } on AppException {
        // Local session cleanup must still happen when server logout fails.
      }
    }

    await _tokenStorage.clearSession();
  }

  AuthSession _parseLoginResponse(dynamic json, UserRole role) {
    if (json is! Map<String, dynamic>) {
      throw const AppException('Invalid login response from server.');
    }

    final token = json['token']?.toString() ??
        json['access_token']?.toString() ??
        json['jwt']?.toString();

    if (token == null || token.isEmpty) {
      throw const AppException(
        'Login succeeded but no token was returned. Confirm the backend login response before completing auth migration.',
      );
    }

    return AuthSession(token: token, role: role);
  }
}

