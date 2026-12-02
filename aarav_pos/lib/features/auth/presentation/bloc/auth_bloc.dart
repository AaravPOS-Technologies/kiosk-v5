import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

final class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repository;

  AuthBloc({required this.repository}) : super(const AuthState()) {
    on<LoginSubmitted>(_onLoginSubmitted);
  }

  Future<void> _onLoginSubmitted(
    LoginSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    // Ignore duplicate taps while sign-in is in flight.
    if (state.isSubmitting) return;

    final email = event.email.trim();
    if (!_isValidEmail(email)) {
      emit(const AuthState.failure('Enter a valid email address.'));
      return;
    }
    if (event.password.isEmpty) {
      emit(const AuthState.failure('Enter your password.'));
      return;
    }

    emit(const AuthState.submitting());
    try {
      await repository.signIn(email: email, password: event.password);
      emit(const AuthState.authenticated());
    } catch (_) {
      emit(const AuthState.failure('Sign in failed. Please try again.'));
    }
  }

  bool _isValidEmail(String email) =>
      RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email);
}
