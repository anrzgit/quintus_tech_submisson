class User {
  final String id;
  final String? name;
  final String email;
  final String password;
  final List<String>? favoriteBlogs;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.favoriteBlogs,
  });

  @override
  String toString() {
    return 'User(id: $id, name: $name, email: $email, password: $password, favoriteBlogs: $favoriteBlogs)';
  }
}
