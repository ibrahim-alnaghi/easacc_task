import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'webview_progress_indicator.dart';

class WebViewContent extends StatelessWidget {
  final WebViewController controller;
  final bool isLoading;
  final double loadingProgress;

  const WebViewContent({
    super.key,
    required this.controller,
    required this.isLoading,
    required this.loadingProgress,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (isLoading && loadingProgress < 1.0)
          WebViewProgressIndicator(progress: loadingProgress),
        Expanded(child: WebViewWidget(controller: controller)),
      ],
    );
  }
}
