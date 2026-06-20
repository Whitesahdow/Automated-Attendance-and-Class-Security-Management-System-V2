import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../../app/app_locator.dart';
import '../../../app/app_routes.dart';

class FrontViewModel extends BaseViewModel {
  FrontViewModel({NavigationService? navigationService})
      : _navigationService = navigationService ?? locator<NavigationService>();

  final NavigationService _navigationService;

  Future<void> goToLogin() async {
    await _navigationService.replaceWith(AppRoutes.login);
  }
}

