import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class LoginSuccessSnackbar {
  static SnackBar build(User user) {
    return SnackBar(
      content: LoginSuccessSnackbarContent(user: user),
      backgroundColor: AppTheme.successColor,
      duration: const Duration(seconds: 4),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}

class LoginSuccessSnackbarContent extends StatelessWidget {
  final User user;

  const LoginSuccessSnackbarContent({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        UserAvatar(user: user),
        const SizedBox(width: 12),
        Expanded(child: UserWelcomeInfo(user: user)),
      ],
    );
  }
}

class UserAvatar extends StatelessWidget {
  final User user;

  const UserAvatar({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 20,
      backgroundImage: user.photoURL != null
          ? NetworkImage(user.photoURL!)
          : null,
      backgroundColor: Colors.white.withValues(alpha: 0.3),
      child: user.photoURL == null
          ? const Icon(Icons.person, size: 20, color: Colors.white)
          : null,
    );
  }
}

class UserWelcomeInfo extends StatelessWidget {
  final User user;

  const UserWelcomeInfo({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Welcome back!',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: Colors.white,
          ),
        ),
        Text(
          user.displayName ?? 'User',
          style: const TextStyle(fontSize: 12, color: Colors.white),
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
