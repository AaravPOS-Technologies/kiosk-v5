import 'package:equatable/equatable.dart';

enum AuthStatus { idle, submitting, authenticated, failure }

final class AuthState extends Equatable {
  final AuthStatus status;
  final String? errorMessage;

  const AuthState({this.status = AuthStatus.idle, this.errorMessage});

  const AuthState.submitting() : this(status: AuthStatus.submitting);
  const AuthState.authenticated() : this(status: AuthStatus.authenticated);
  const AuthState.failure(String message)
    : this(status: AuthStatus.failure, errorMessage: message);

  bool get isSubmitting => status == AuthStatus.submitting;
  bool get isAuthenticated => status == AuthStatus.authenticated;

  @override
  List<Object?> get props => [status, errorMessage];
}
