import 'package:flutter_riverpod/flutter_riverpod.dart';

class User {
  final String email;
  final String password;
  User({required this.email, required this.password});
}

class AuthNotifier extends StateNotifier<User?> {
  AuthNotifier() : super(null);

  void login(String email, String password, List<User> users) {
    final user = users.firstWhere(
          (u) => u.email == email && u.password == password,
      orElse: () => User(email: '', password: ''),
    );
    if (user.email.isNotEmpty) {
      state = user;
    }
  }

  void logout() => state = null;
}

final authProvider = StateNotifierProvider<AuthNotifier, User?>((ref) {
  return AuthNotifier();
});

/// Counter Provider
final counterProvider = StateProvider<int>((ref) => 0);
