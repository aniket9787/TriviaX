import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum UserRole { user, admin }

class AuthState {
  final UserRole role;
  final bool isAuthenticated;

  AuthState({this.role = UserRole.user, this.isAuthenticated = false});

  AuthState copyWith({UserRole? role, bool? isAuthenticated}) {
    return AuthState(
      role: role ?? this.role,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(AuthState()) {
    checkAuthStatus();
  }

  Future<void> checkAuthStatus() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final isAdmin = prefs.getBool('isAdmin') ?? false;
      if (isAdmin) {
        state = state.copyWith(role: UserRole.admin, isAuthenticated: true);
      }
    } catch (e) {
      // Handle error
    }
  }

  Future<bool> loginAsAdmin(String password) async {
    // Password is 'admin123'
    if (password == 'admin123') {
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('isAdmin', true);
        state = state.copyWith(role: UserRole.admin, isAuthenticated: true);
        return true;
      } catch (e) {
        return false;
      }
    }
    return false;
  }

  Future<void> logout() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('isAdmin');
      state = state.copyWith(role: UserRole.user, isAuthenticated: false);
    } catch (e) {
      // Handle error
    }
  }
}
