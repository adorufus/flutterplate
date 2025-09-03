import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  static const AndroidOptions _androidOptions = AndroidOptions(
    encryptedSharedPreferences: true
  );
  
  static const FlutterSecureStorage _storage = FlutterSecureStorage(aOptions: _androidOptions);
  
  // Key constants for secure storage
  static const String _accessTokenKey = 'access_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _userIdKey = 'user_id';
  static const String _userRoleKey = 'user_role';
  static const String _userNipNrpKey = 'user_nip_nrp';
  static const String _userEmailKey = 'user_email';
  static const String _userNameKey = 'user_name';
  static const String _isLoggedInKey = 'is_logged_in';
  static const String _biometricEnabledKey = 'biometric_enabled';
  static const String _pinCodeKey = 'pin_code';

  /// Store access token securely
  Future<void> storeAccessToken(String token) async {
    await _storage.write(key: _accessTokenKey, value: token);
  }

  /// Retrieve access token
  Future<String?> getAccessToken() async {
    return await _storage.read(key: _accessTokenKey);
  }

  /// Store refresh token securely
  Future<void> storeRefreshToken(String token) async {
    await _storage.write(key: _refreshTokenKey, value: token);
  }

  /// Retrieve refresh token
  Future<String?> getRefreshToken() async {
    return await _storage.read(key: _refreshTokenKey);
  }

  /// Store user ID securely
  Future<void> storeUserId(String userId) async {
    await _storage.write(key: _userIdKey, value: userId);
  }

  /// Store user role securely
  Future<void> storeUserRole(String role) async {
    await _storage.write(key: _userRoleKey, value: role);
  }
 
  /// Retrieve user ID
  Future<String?> getUserId() async {
    return await _storage.read(key: _userIdKey);
  }

  /// Retrieve user role
  Future<String?> getUserRole() async {
    return await _storage.read(key: _userRoleKey);
  }

  /// Store user NIP/NRP securely
  Future<void> storeUserNipNrp(String nipNrp) async {
    await _storage.write(key: _userNipNrpKey, value: nipNrp);
  }

  /// Retrieve user NIP/NRP
  Future<String?> getUserNipNrp() async {
    return await _storage.read(key: _userNipNrpKey);
  }

  /// Store user email securely
  Future<void> storeUserEmail(String email) async {
    await _storage.write(key: _userEmailKey, value: email);
  }

  /// Retrieve user email
  Future<String?> getUserEmail() async {
    return await _storage.read(key: _userEmailKey);
  }

  /// Store user name securely
  Future<void> storeUserName(String name) async {
    await _storage.write(key: _userNameKey, value: name);
  }

  /// Retrieve user name
  Future<String?> getUserName() async {
    return await _storage.read(key: _userNameKey);
  }

  /// Store login status
  Future<void> storeLoginStatus(bool isLoggedIn) async {
    await _storage.write(key: _isLoggedInKey, value: isLoggedIn.toString());
  }

  /// Retrieve login status
  Future<bool> getLoginStatus() async {
    final status = await _storage.read(key: _isLoggedInKey);
    return status == 'true';
  }

  /// Store biometric authentication preference
  Future<void> storeBiometricEnabled(bool enabled) async {
    await _storage.write(key: _biometricEnabledKey, value: enabled.toString());
  }

  /// Retrieve biometric authentication preference
  Future<bool> getBiometricEnabled() async {
    final enabled = await _storage.read(key: _biometricEnabledKey);
    return enabled == 'true';
  }

  /// Store PIN code securely
  Future<void> storePinCode(String pinCode) async {
    await _storage.write(key: _pinCodeKey, value: pinCode);
  }

  /// Retrieve PIN code
  Future<String?> getPinCode() async {
    return await _storage.read(key: _pinCodeKey);
  }

  /// Store any custom key-value pair securely
  Future<void> storeValue(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  /// Retrieve any custom value by key
  Future<String?> getValue(String key) async {
    return await _storage.read(key: key);
  }

  /// Delete a specific key
  Future<void> deleteValue(String key) async {
    await _storage.delete(key: key);
  }

  /// Clear all stored data
  Future<void> clearAll() async {
    await _storage.deleteAll();
  }

  /// Clear only authentication-related data
  Future<void> clearAuthData() async {
    await _storage.delete(key: _accessTokenKey);
    await _storage.delete(key: _refreshTokenKey);
    await _storage.delete(key: _userIdKey);
    await _storage.delete(key: _userRoleKey);
    await _storage.delete(key: _userNipNrpKey);
    await _storage.delete(key: _userEmailKey);
    await _storage.delete(key: _userNameKey);
    await _storage.delete(key: _isLoggedInKey);
  }

  /// Check if a key exists
  Future<bool> containsKey(String key) async {
    return await _storage.containsKey(key: key);
  }

  /// Get all stored keys
  Future<List<String>> getAllKeys() async {
    return await _storage.readAll().then((map) => map.keys.toList());
  }
}