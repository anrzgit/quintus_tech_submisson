import 'package:flutter/cupertino.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:quintus_tech_assignment/core/common/constants.dart';
import 'package:quintus_tech_assignment/features/auth/models/user_model.dart';
import 'package:uuid/uuid.dart';

class AuthRepository {
  final Box _usersBox = Hive.box(Constants.usersBox);
  final Box _sessionBox = Hive.box(Constants.sessionBox);
  static const String _currentUserKey = 'current_user_email';

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay

    if (_usersBox.containsKey(email)) {
      throw Exception('Email already in use. Please try a different email.');
    }

    final id = Uuid().v4();
    final List<String> favoriteBlogs = [];
    final user = UserModel(
      id: id,
      name: name,
      email: email,
      password: password,
      favoriteBlogs: favoriteBlogs,
    );

    await _usersBox.put(email, user.toJson());
    await _sessionBox.put(_currentUserKey, email);
  }

  /// Signs in an existing user.
  Future<void> signIn({required String email, required String password}) async {
    await Future.delayed(const Duration(seconds: 1));

    if (!_usersBox.containsKey(email)) {
      throw Exception('User not found. Please sign up first.');
    }

    final userData = Map<String, dynamic>.from(_usersBox.get(email));
    final user = UserModel.fromJson(userData);

    if (user.password != password) {
      throw Exception('Incorrect password. Please try again.');
    }

    //save the logged-in user's email in the session
    await _sessionBox.put(_currentUserKey, email);
  }

  Future<void> signOut() async {
    await Future.delayed(const Duration(seconds: 1));
    await _sessionBox.delete(_currentUserKey);
  }

  UserModel? getAuthenticatedUser() {
    final userEmail = _sessionBox.get(_currentUserKey);

    if (userEmail != null && _usersBox.containsKey(userEmail)) {
      final userData = Map<String, dynamic>.from(_usersBox.get(userEmail));
      return UserModel.fromJson(userData);
    }

    return null;
  }

  Future<void> deleteAllUsers() async {
    await _usersBox.clear();
    await _sessionBox.clear();
  }

  Future<void> updateUser(UserModel user) async {
    if (_usersBox.containsKey(user.email)) {
      await _usersBox.put(user.email, user.toJson());
    } else {
      throw Exception('User not found. Cannot update non-existing user.');
    }
  }

  Future<void> removeBlogFromAllFavorites(String blogId) async {
    final userKeys = _usersBox.keys;

    for (final key in userKeys) {
      final userData = Map<String, dynamic>.from(_usersBox.get(key));
      final user = UserModel.fromJson(userData);

      if (user.favoriteBlogs?.contains(blogId) == true) {
        final updatedFavorites = List<String>.from(user.favoriteBlogs!)
          ..remove(blogId);

        final updatedUser = UserModel(
          id: user.id,
          name: user.name,
          email: user.email,
          password: user.password,
          favoriteBlogs: updatedFavorites,
        );

        await _usersBox.put(user.email, updatedUser.toJson());
      }
    }
  }
}
