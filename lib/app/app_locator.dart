import 'package:get_it/get_it.dart';
import 'package:stacked_services/stacked_services.dart';

import '../core/network/api_client.dart';
import '../services/auth_service.dart';
import '../services/session_state_service.dart';
import '../services/token_storage_service.dart';

final locator = GetIt.instance;

Future<void> setupLocator() async {
  if (locator.isRegistered<TokenStorageService>()) {
    return;
  }

  locator
    ..registerLazySingleton<NavigationService>(NavigationService.new)
    ..registerLazySingleton<DialogService>(DialogService.new)
    ..registerLazySingleton<TokenStorageService>(TokenStorageService.new)
    ..registerLazySingleton<ApiClient>(
      () => ApiClient(locator<TokenStorageService>()),
    )
    ..registerLazySingleton<AuthService>(
      () => AuthService(
        locator<ApiClient>(),
        locator<TokenStorageService>(),
      ),
    )
    ..registerLazySingleton<SessionStateService>(SessionStateService.new);
}

