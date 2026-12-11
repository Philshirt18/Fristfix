import 'dart:async';
import 'package:flutter/foundation.dart';
import '../services/local_storage_service.dart';
import '../services/auth_service.dart';

/// Manages app-wide state: login, prompt dismissals.
/// Delegates to AuthService – never touches Firebase directly.
class AppStateProvider extends ChangeNotifier {
  final LocalStorageService _storage;
  final AuthService _authService;

  StreamSubscription? _authSub;

  AppStateProvider({
    required LocalStorageService storage,
    required AuthService authService,
  })  : _storage = storage,
        _authService = authService {
    // Listen to auth state changes
    _authSub = _authService.authStateChanges.listen((user) {
      _storage.setIsLoggedInCache(user != null);
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _authSub?.cancel();
    super.dispose();
  }

  // --- Getters ---

  bool get isLoggedIn => _authService.isLoggedIn || _storage.isLoggedInCache;
  bool get hasDismissedSignupPrompt => _storage.hasDismissedSignupPrompt;
  bool get backupEnabled => _storage.backupEnabled;

  // --- Computed helpers ---

  bool shouldShowSignupPrompt(int activeCount) {
    const signupPromptThreshold = 3;
    return activeCount >= signupPromptThreshold &&
        !isLoggedIn &&
        !hasDismissedSignupPrompt;
  }

  // --- Actions ---

  Future<void> dismissSignupPrompt() async {
    await _storage.setHasDismissedSignupPrompt(true);
    notifyListeners();
  }

  Future<void> setLoggedIn(bool value) async {
    await _storage.setIsLoggedInCache(value);
    notifyListeners();
  }

  Future<void> setBackupEnabled(bool value) async {
    await _storage.setBackupEnabled(value);
    notifyListeners();
  }
}
