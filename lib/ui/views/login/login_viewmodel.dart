import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../../app/app_locator.dart';
import '../../../app/app_routes.dart';
import '../../../core/enums/user_role.dart';
import '../../../core/errors/app_exception.dart';
import '../../../services/auth_service.dart';

class LoginViewModel extends BaseViewModel {
  LoginViewModel({
    AuthService? authService,
    NavigationService? navigationService,
  })  : _authService = authService ?? locator<AuthService>(),
        _navigationService = navigationService ?? locator<NavigationService>();

  final AuthService _authService;
  final NavigationService _navigationService;

  UserRole? _selectedRole;
  String _email = '';
  String _password = '';
  String? _errorMessage;

  UserRole? get selectedRole => _selectedRole;
  String? get errorMessage => _errorMessage;
  bool get canSubmit =>
      _selectedRole != null && _email.trim().isNotEmpty && _password.isNotEmpty;

  void selectRole(UserRole role) {
    _selectedRole = role;
    _errorMessage = null;
    rebuildUi();
  }

  void updateEmail(String value) {
    _email = value;
    _errorMessage = null;
    rebuildUi();
  }

  void updatePassword(String value) {
    _password = value;
    _errorMessage = null;
    rebuildUi();
  }

  Future<void> login() async {
    final role = _selectedRole;
    if (role == null) {
      _setError('Please select Student or Teacher.');
      return;
    }
    if (!canSubmit) {
      _setError('Email and password are required.');
      return;
    }

    try {
      final session = await runBusyFuture(
        _authService.login(
          role: role,
          email: _email.trim(),
          password: _password,
        ),
      );

      final route = switch (session.role) {
        UserRole.student => AppRoutes.studentHome,
        UserRole.instructor => AppRoutes.instructorHome,
      };
      await _navigationService.clearStackAndShow(route);
    } on AppException catch (error) {
      _setError(error.message);
    } catch (_) {
      _setError('Login failed. Please try again.');
    }
  }

  void _setError(String message) {
    _errorMessage = message;
    rebuildUi();
  }
}

