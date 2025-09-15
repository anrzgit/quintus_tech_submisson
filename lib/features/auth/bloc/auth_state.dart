part of 'auth_bloc.dart';

@immutable
abstract class AuthState {}

// Initial state before any authentication action has been taken
class AuthInitial extends AuthState {}

// State when an authentication process (sign-in/sign-out) is in progress
class AuthLoading extends AuthState {}

// State when the user is successfully authenticated
class AuthSuccess extends AuthState {
  final UserModel user;

  AuthSuccess({required this.user});
}

// State when an authentication attempt fails
class AuthFailure extends AuthState {
  final String message;

  AuthFailure({required this.message});
}

// State when the user is not authenticated
class AuthUnauthenticated extends AuthState {}
