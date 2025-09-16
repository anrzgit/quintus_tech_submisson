import 'package:quintus_tech_assignment/core/entities/user.dart';

class UserModel extends User {
  UserModel({
    required super.id,
    required super.name,
    required super.email,
    required super.password,
    required super.favoriteBlogs,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? 'ID not found',
      name: json['name'] ?? 'name not found',
      email: json['email'] ?? 'email not found',
      password: json['password'] ?? 'password not found',
      favoriteBlogs: List<String>.from(json['favoriteBlogs'] ?? []),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'password': password,
      'favoriteBlogs': favoriteBlogs,
    };
  }

  @override
  String toString() {
    return 'UserModel(id: $id, name: $name, email: $email, password: $password, favoriteBlogs: $favoriteBlogs)';
  }
}
