import '../../domain/repositories/auth_repository.dart';

/// Local stand-in for the authentication API used by this kiosk demo.
class DemoAuthRepository implements AuthRepository {
  const DemoAuthRepository();

  @override
  Future<void> signIn({required String email, required String password}) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    // The demo has no credential service yet. Form validation is handled by
    // AuthBloc; the repository is the single seam to replace with a real API.
  }
}
