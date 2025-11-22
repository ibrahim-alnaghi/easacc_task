import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../widgets/webview_app_bar.dart';
import '../widgets/webview_content.dart';
import '../widgets/webview_error_snackbar.dart';

class WebViewPage extends StatefulWidget {
  final String url;

  const WebViewPage({super.key, required this.url});

  @override
  State<WebViewPage> createState() => _WebViewPageState();
}

class _WebViewPageState extends State<WebViewPage> {
  late WebViewController _controller;
  bool _isLoading = true;
  double _loadingProgress = 0.0;

  @override
  void initState() {
    super.initState();
    _initializeWebView();
  }

  void _initializeWebView() {
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..setNavigationDelegate(_createNavigationDelegate())
      ..enableZoom(true)
      ..loadRequest(Uri.parse(widget.url));
  }

  NavigationDelegate _createNavigationDelegate() {
    return NavigationDelegate(
      onNavigationRequest: _handleNavigationRequest,
      onPageStarted: _handlePageStarted,
      onPageFinished: _handlePageFinished,
      onProgress: _handleProgress,
      onWebResourceError: _handleWebResourceError,
      onHttpError: _handleHttpError,
    );
  }

  NavigationDecision _handleNavigationRequest(NavigationRequest request) {
    return NavigationDecision.navigate;
  }

  void _handlePageStarted(String url) {
    setState(() {
      _isLoading = true;
      _loadingProgress = 0.0;
    });
  }

  void _handlePageFinished(String url) {
    setState(() {
      _isLoading = false;
      _loadingProgress = 1.0;
    });
  }

  void _handleProgress(int progress) {
    setState(() {
      _loadingProgress = progress / 100.0;
    });
  }

  void _handleWebResourceError(WebResourceError error) {
    setState(() {
      _isLoading = false;
    });

    if (error.isForMainFrame ?? false) {
      _showErrorSnackbar(error.description);
    }
  }

  void _handleHttpError(HttpResponseError error) {
    setState(() {
      _isLoading = false;
    });
  }

  void _showErrorSnackbar(String errorDescription) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(WebViewErrorSnackbar.build(errorDescription, _controller));
  }

  Future<bool> _handleBackNavigation() async {
    final canGoBack = await _controller.canGoBack();
    if (canGoBack) {
      await _controller.goBack();
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        final shouldPop = await _handleBackNavigation();
        if (shouldPop && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        appBar: WebViewAppBar(controller: _controller),
        body: WebViewContent(
          controller: _controller,
          isLoading: _isLoading,
          loadingProgress: _loadingProgress,
        ),
      ),
    );
  }
}
