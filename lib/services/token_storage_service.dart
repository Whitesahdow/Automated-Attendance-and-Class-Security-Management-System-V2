import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../core/constants/storage_keys.dart';
import '../core/enums/user_role.dart';

class TokenStorageService {
  TokenStorageService({FlutterSecureStorage? secureStorage})
      : _secureStorage = secureStorage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _secureStorage;

  Future<void> saveSession({
    required String token,
    required UserRole role,
  }) async {
    await _secureStorage.write(key: StorageKeys.authToken, value: token);
    await _secureStorage.write(key: StorageKeys.userRole, value: role.storageValue);
  }

  Future<String?> readToken() {
    return _secureStorage.read(key: StorageKeys.authToken);
  }

  Future<UserRole?> readRole() async {
    final value = await _secureStorage.read(key: StorageKeys.userRole);
    return UserRole.fromStorageValue(value);
  }

  Future<void> clearSession() async {
    await _secureStorage.delete(key: StorageKeys.authToken);
    await _secureStorage.delete(key: StorageKeys.userRole);
  }
}

