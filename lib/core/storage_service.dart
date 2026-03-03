import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'constants.dart';

class StorageService {
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  static Future<void> saveToken(String token) async {
    await _storage.write(key: AppConstants.tokenKey, value: token);
  }

  static Future<String?> getToken() async {
    return await _storage.read(key: AppConstants.tokenKey);
  }

  static Future<void> deleteToken() async {
    await _storage.delete(key: AppConstants.tokenKey);
  }

  static Future<void> saveUserJson(String json) async {
    await _storage.write(key: AppConstants.userKey, value: json);
  }

  static Future<String?> getUserJson() async {
    return await _storage.read(key: AppConstants.userKey);
  }

  static Future<void> deleteUser() async {
    await _storage.delete(key: AppConstants.userKey);
  }

  static Future<void> saveListingsJson(String json) async {
    await _storage.write(key: AppConstants.listingsKey, value: json);
  }

  static Future<String?> getListingsJson() async {
    return await _storage.read(key: AppConstants.listingsKey);
  }

  static Future<void> deleteListings() async {
    await _storage.delete(key: AppConstants.listingsKey);
  }

  static Future<bool> hasToken() async {
    final token = await _storage.read(key: AppConstants.tokenKey);
    return token != null && token.isNotEmpty;
  }

  static Future<void> clearAll() async {
    await _storage.deleteAll();
  }
}
