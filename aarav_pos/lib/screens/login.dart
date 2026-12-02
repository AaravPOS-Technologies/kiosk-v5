import 'package:flutter/material.dart';

import '../core/app_colors.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../features/auth/presentation/bloc/auth_bloc.dart';
import '../features/auth/presentation/bloc/auth_event.dart';
import '../features/auth/presentation/bloc/auth_state.dart';
import '../core/app_strings.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import '../core/theme.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginState();
}

class _LoginState extends State<LoginScreen> {
  final email = TextEditingController();
  final pass = TextEditingController();
  bool hide = true;
  bool remember = false;

  bool get ok => email.text.isNotEmpty && pass.text.isNotEmpty;

  InputDecoration _dec(String hint, {Widget? suffix}) => InputDecoration(
    hintText: hint,
    suffixIcon: suffix,
    isDense: true,
    hintStyle: AppTypography.smallBody.copyWith(color: Colors.black26),
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    constraints: const BoxConstraints(minHeight: 48),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(6),
      borderSide: const BorderSide(color: AppColors.border),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(6),
      borderSide: const BorderSide(color: AppColors.border),
    ),
  );

  @override
  void dispose() {
    email.dispose();
    pass.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tab = R.tablet(context);
    final form = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(AppStrings.login, style: AppTypography.sectionTitle),
        const SizedBox(height: 8),
        CardBox(
          color: Colors.white,
          border: AppColors.border,
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(AppStrings.emailAddress, style: AppTypography.label),
              const SizedBox(height: 6),
              TextField(
                controller: email,
                onChanged: (_) => setState(() {}),
                keyboardType: TextInputType.emailAddress,
                decoration: _dec(AppStrings.enterEmail),
              ),
              const SizedBox(height: 14),
              const Text(AppStrings.password, style: AppTypography.label),
              const SizedBox(height: 6),
              TextField(
                controller: pass,
                obscureText: hide,
                onChanged: (_) => setState(() {}),
                decoration: _dec(
                  AppStrings.enterPassword,
                  suffix: IconButton(
                    icon: Icon(
                      hide
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: 18,
                    ),
                    onPressed: () => setState(() => hide = !hide),
                  ),
                ),
              ),
              SizedBox(height: 5.0),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: Checkbox(
                      value: remember,
                      activeColor: kRed,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                      onChanged: (value) =>
                          setState(() => remember = value ?? false),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    AppStrings.rememberMe,
                    style: AppTypography.caption.copyWith(color: Colors.black),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state.isAuthenticated) {
              Navigator.pushReplacementNamed(context, '/home');
            }
            if (state.status == AuthStatus.failure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.errorMessage ?? AppStrings.invalidEmail),
                ),
              );
            }
          },
          builder: (context, state) => PrimaryButton(
            state.isSubmitting
                ? AppStrings.pleaseWait
                : AppStrings.logIn,
            onTap: ok && !state.isSubmitting
                ? () => context.read<AuthBloc>().add(
                    LoginSubmitted(email.text, pass.text),
                  )
                : null,
          ),
        ),
      ],
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          const Positioned.fill(child: AuthGrid()),
          SafeArea(
            child: Body(
              maxWidth: 480,
              child: Padding(
                padding: EdgeInsets.all(R.pad(context)),
                child: tab
                    ? Center(
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Logo(size: 64),
                              const SizedBox(height: 48),
                              form,
                            ],
                          ),
                        ),
                      )
                    : Column(
                        children: [
                          const Spacer(),
                          const Logo(size: 56),
                          const Spacer(),
                          Flexible(
                            flex: 6,
                            child: SingleChildScrollView(child: form),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
