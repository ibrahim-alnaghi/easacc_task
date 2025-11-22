import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../../../core/theme/app_theme.dart';

class WebViewErrorSnackbar {
  static SnackBar build(String errorDescription, WebViewController controller) {
    return SnackBar(
      content: Row(
        children: [
          const Icon(Icons.error_outline, color: Colors.white),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Error: $errorDescription',
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
      backgroundColor: AppTheme.errorColor,
      duration: const Duration(seconds: 4),
      action: SnackBarAction(
        label: 'Retry',
        textColor: Colors.white,
        onPressed: () => controller.reload(),
      ),
    );
  }
}
