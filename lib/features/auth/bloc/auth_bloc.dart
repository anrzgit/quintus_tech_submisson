import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quintus_tech_assignment/features/auth/models/user_model.dart';
import 'package:quintus_tech_assignment/features/auth/repo/auth_repo.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _authRepository;

  AuthBloc({required AuthRepository authRepository})
    : _authRepository = authRepository,
      super(AuthInitial()) {
    on<AuthStatusChecked>(_onAuthStatusChecked);
    on<AuthSignUpEvent>(_onSignUpRequested);
    on<AuthSignInEvent>(_onSignInRequested);
    on<AuthSignOutEvent>(_onSignOutRequested);
  }

  void _onAuthStatusChecked(AuthStatusChecked event, Emitter<AuthState> emit) {
    try {
      final user = _authRepository.getAuthenticatedUser();
      if (user != null) {
        emit(AuthSuccess(user: user));
      } else {
        emit(AuthUnauthenticated());
      }
    } catch (e) {
      emit(AuthFailure(error: e.toString()));
    }
  }

  Future<void> _onSignUpRequested(
    AuthSignUpEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      await _authRepository.signUp(
        name: event.name,
        email: event.email,
        password: event.password,
      );
      final user = _authRepository.getAuthenticatedUser();
      // After successful sign-up, the user is automatically logged in
      if (user != null) {
        emit(AuthSuccess(user: user));
      } else {
        emit(AuthFailure(error: 'Sign-up failed unexpectedly.'));
      }
    } catch (e) {
      emit(AuthFailure(error: e.toString()));
    }
  }

  Future<void> _onSignInRequested(
    AuthSignInEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      await _authRepository.signIn(
        email: event.email,
        password: event.password,
      );
      final user = _authRepository.getAuthenticatedUser();
      if (user != null) {
        emit(AuthSuccess(user: user));
      } else {
        emit(AuthFailure(error: 'Sign-in failed unexpectedly.'));
      }
    } catch (e) {
      emit(AuthFailure(error: e.toString()));
    }
  }

  Future<void> _onSignOutRequested(
    AuthSignOutEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      await _authRepository.signOut();
      emit(AuthUnauthenticated());
    } catch (e) {
      emit(AuthFailure(error: e.toString()));
    }
  }

  void addDeleteAllUsersEvent(
    DeleteAllUsersEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      await _authRepository.deleteAllUsers();
      emit(AuthUnauthenticated());
    } catch (e) {
      emit(AuthFailure(error: e.toString()));
    }
  }
}
