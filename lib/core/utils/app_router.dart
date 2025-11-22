import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/Settings/presentation/pages/settings_page.dart';
import '../../features/Settings/presentation/bloc/settings_bloc.dart';
import '../../features/webview/presentation/pages/webview_page.dart';
import '../di/injection_container.dart';

class AppRouter {
  static const String login = '/';
  static const String settings = '/settings';
  static const String webview = '/webview';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => sl<AuthBloc>(),
            child: const LoginPage(),
          ),
        );
      case AppRouter.settings:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => sl<SettingsBloc>(),
            child: const SettingsPage(),
          ),
        );
      case webview:
        final url = settings.arguments as String;
        return MaterialPageRoute(builder: (_) => WebViewPage(url: url));
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
