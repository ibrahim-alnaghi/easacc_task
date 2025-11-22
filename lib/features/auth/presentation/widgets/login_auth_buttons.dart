import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import 'animated_social_button.dart';
import 'login_loading_indicator.dart';

class LoginAuthButtons extends StatelessWidget {
  const LoginAuthButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is AuthLoading) {
          return const LoginLoadingIndicator();
        }

        return Column(
          children: [
            AnimatedSocialButton(
              onPressed: () =>
                  context.read<AuthBloc>().add(SignInWithGoogleEvent()),
              icon: Icons.g_mobiledata,
              label: 'Continue with Google',
              backgroundColor: Colors.white,
              textColor: const Color(0xFF1F2937),
            ),
            const SizedBox(height: 16),
            AnimatedSocialButton(
              onPressed: () =>
                  context.read<AuthBloc>().add(SignInWithFacebookEvent()),
              icon: Icons.facebook,
              label: 'Continue with Facebook',
              backgroundColor: const Color(0xFF1877F2),
              textColor: Colors.white,
            ),
          ],
        );
      },
    );
  }
}
