// lib/features/auth/bloc/auth_event.dart

part of 'auth_bloc.dart';

@immutable
abstract class AuthEvent {}

class AuthSignUpEvent extends AuthEvent {
  final String name;
  final String email;
  final String password;

  AuthSignUpEvent({
    required this.name,
    required this.email,
    required this.password,
  });
}

class AuthSignInEvent extends AuthEvent {
  final String email;
  final String password;

  AuthSignInEvent({required this.email, required this.password});
}

class AuthSignOutEvent extends AuthEvent {}

class AuthStatusChecked extends AuthEvent {}

class DeleteAllUsersEvent extends AuthEvent {}

class UpdateFavoriteBlogsEvent extends AuthEvent {
  final String userEmail;
  final List<String> favoriteBlogs;

  UpdateFavoriteBlogsEvent({
    required this.userEmail,
    required this.favoriteBlogs,
  });
}

class RemoveBlogFromAllFavoritesEvent extends AuthEvent {
  final String blogId;
  RemoveBlogFromAllFavoritesEvent({required this.blogId});
}
