import 'package:hive_flutter/hive_flutter.dart';
import 'package:quintus_tech_assignment/features/auth/models/user_model.dart';

class AuthRepository {
  final Box _box = Hive.box('auth_box');

  Future<void> signIn({required String email, required String password}) async {
    await Future.delayed(const Duration(seconds: 1));
    if (password != 'password') {
      throw Exception('Incorrect password');
    }
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final user = UserModel(id: id, email: email, password: password);
    await _box.put('user', user.toJson());
  }

  Future<void> signOut() async {
    await _box.delete('user');
  }

  UserModel? getAuthenticatedUser() {
    final userData = _box.get('user');
    if (userData != null) {
      return UserModel.fromJson(userData);
    }
    return null;
  }
}
