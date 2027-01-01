import 'package:flutter/foundation.dart';

import '../services/storage_service.dart';

/// Offline-first authentication state manager backed by SharedPreferences.
/// Passwords are never persisted locally.
class AuthProvider extends ChangeNotifier {
  AuthProvider(
    this._storage, {
    this.simulatedDelay = const Duration(milliseconds: 500),
  })  : _rememberMe = _storage.loadRememberMe(),
        _rememberedEmail = _storage.loadRememberedEmail(),
        _isLoggedIn = _storage.loadIsLoggedIn(),
        _userEmail = _storage.loadUserEmail(),
        _userName = _storage.loadUserName();

  final StorageService _storage;
  final Duration simulatedDelay;

  bool _rememberMe;
  String _rememberedEmail;
  bool _isLoggedIn;
  String _userEmail;
  String _userName;
  bool _isLoading = false;

  bool get rememberMe => _rememberMe;
  String get rememberedEmail => _rememberedEmail;
  bool get isLoggedIn => _isLoggedIn;
  String get userEmail => _userEmail;
  String get userName => _userName;
  bool get isLoading => _isLoading;

  Future<bool> login({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    _setLoading(true);
    try {
      await Future<void>.delayed(simulatedDelay);
      final normalizedEmail = email.trim();
      final derivedName = _deriveNameFromEmail(normalizedEmail);

      _rememberMe = rememberMe;
      _rememberedEmail = rememberMe ? normalizedEmail : '';
      _isLoggedIn = true;
      _userEmail = normalizedEmail;
      _userName = _userName.isNotEmpty ? _userName : derivedName;

      await _storage.saveRememberedCredentials(
        rememberMe: rememberMe,
        email: normalizedEmail,
      );
      await _storage.saveAuthSession(
        isLoggedIn: true,
        email: normalizedEmail,
        name: _userName,
      );
      return true;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    try {
      await Future<void>.delayed(simulatedDelay);
      final normalizedEmail = email.trim();
      final normalizedName = name.trim();

      _isLoggedIn = true;
      _userEmail = normalizedEmail;
      _userName = normalizedName;
      _rememberMe = true;
      _rememberedEmail = normalizedEmail;

      await _storage.saveRememberedCredentials(
        rememberMe: true,
        email: normalizedEmail,
      );
      await _storage.saveAuthSession(
        isLoggedIn: true,
        email: normalizedEmail,
        name: normalizedName,
      );
      return true;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> requestPasswordReset({required String email}) async {
    _setLoading(true);
    try {
      await Future<void>.delayed(simulatedDelay);
      return email.trim().isNotEmpty;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    _userEmail = '';
    _userName = '';
    await _storage.saveAuthSession(
      isLoggedIn: false,
      email: '',
      name: '',
    );
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  String _deriveNameFromEmail(String email) {
    final prefix = email.split('@').first;
    if (prefix.isEmpty) {
      return 'Member';
    }
    return prefix[0].toUpperCase() + prefix.substring(1);
  }
}
