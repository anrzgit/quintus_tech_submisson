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
    on<DeleteAllUsersEvent>(_deleteAllUsersEvent);
    on<UpdateFavoriteBlogsEvent>(_updateFavoriteBlogsEvent);
    on<RemoveBlogFromAllFavoritesEvent>(_removeBlogFromAllFavoritesEvent);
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

  void _deleteAllUsersEvent(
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

  void _updateFavoriteBlogsEvent(
    UpdateFavoriteBlogsEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final user = _authRepository.getAuthenticatedUser();
      if (user != null && user.email == event.userEmail) {
        final updatedUser = UserModel(
          id: user.id,
          name: user.name,
          email: user.email,
          password: user.password,
          favoriteBlogs: event.favoriteBlogs,
        );
        await _authRepository.updateUser(updatedUser);
        emit(AuthSuccess(user: updatedUser));
      } else {
        emit(AuthFailure(error: 'User not found or email mismatch.'));
      }
    } catch (e) {
      emit(AuthFailure(error: e.toString()));
    }
  }

  void _removeBlogFromAllFavoritesEvent(
    RemoveBlogFromAllFavoritesEvent event,
    Emitter<AuthState> emit,
  ) async {
    // emit(AuthLoading());
    try {
      await _authRepository.removeBlogFromAllFavorites(event.blogId);
      final currentUser = _authRepository.getAuthenticatedUser();
      if (state is AuthSuccess && currentUser != null) {
        emit(AuthSuccess(user: currentUser));
      }
    } catch (e) {
      emit(AuthFailure(error: e.toString()));
    }
  }
}
