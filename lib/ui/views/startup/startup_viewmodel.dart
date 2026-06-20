import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../../app/app_locator.dart';
import '../../../app/app_routes.dart';
import '../../../core/enums/user_role.dart';
import '../../../services/auth_service.dart';

class StartupViewModel extends BaseViewModel {
  StartupViewModel({
    AuthService? authService,
    NavigationService? navigationService,
  })  : _authService = authService ?? locator<AuthService>(),
        _navigationService = navigationService ?? locator<NavigationService>();

  final AuthService _authService;
  final NavigationService _navigationService;

  Future<void> initialise() async {
    final session = await runBusyFuture(_authService.currentSession());
    final route = switch (session?.role) {
      UserRole.student => AppRoutes.studentHome,
      UserRole.instructor => AppRoutes.instructorHome,
      null => AppRoutes.front,
    };

    await _navigationService.replaceWith(route);
  }
}

