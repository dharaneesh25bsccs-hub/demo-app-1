import 'package:material_ui/material_ui.dart';

import '../services/storage_service.dart';

/// Manages and persists the active Material ThemeMode.
class ThemeProvider extends ChangeNotifier {
  ThemeProvider(this._storage)
      : _themeMode = _storage.loadPreferences().themeMode;

  final StorageService _storage;
  ThemeMode _themeMode;

  ThemeMode get themeMode => _themeMode;

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) {
      return;
    }
    _themeMode = mode;
    notifyListeners();
    await _storage.saveThemeMode(mode);
  }
}
