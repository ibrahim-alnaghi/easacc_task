import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class WebViewProgressIndicator extends StatelessWidget {
  final double progress;

  const WebViewProgressIndicator({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      tween: Tween<double>(begin: 0, end: progress),
      builder: (context, value, _) => LinearProgressIndicator(
        value: value,
        backgroundColor: Colors.transparent,
        color: AppTheme.primaryColor,
        minHeight: 3,
      ),
    );
  }
}
