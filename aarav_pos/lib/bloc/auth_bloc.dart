import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginSubmitted extends AuthEvent {
  final String email, password;
  LoginSubmitted(this.email, this.password);
}

enum AuthStatus { idle, loading, success, failure }

class AuthState extends Equatable {
  final AuthStatus status;
  const AuthState([this.status = AuthStatus.idle]);
  @override
  List<Object?> get props => [status];
}

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(const AuthState()) {
    on<LoginSubmitted>((e, emit) async {
      emit(const AuthState(AuthStatus.loading));
      await Future.delayed(const Duration(milliseconds: 600)); // mock API
      emit(
        AuthState(
          e.email.contains('@') ? AuthStatus.success : AuthStatus.failure,
        ),
      );
    });
  }
}
