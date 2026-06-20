import 'package:flutter/material.dart';

import '../ui/views/front/front_view.dart';
import '../ui/views/login/login_view.dart';
import '../ui/views/startup/startup_view.dart';
import 'app_routes.dart';

Route<dynamic> generateRoute(RouteSettings settings) {
  return switch (settings.name) {
    AppRoutes.startup => _materialRoute(const StartupView(), settings),
    AppRoutes.front => _materialRoute(const FrontView(), settings),
    AppRoutes.login => _materialRoute(const LoginView(), settings),
    AppRoutes.studentHome => _materialRoute(
        const _PlaceholderRoutePage(title: 'Student Home'),
        settings,
      ),
    AppRoutes.instructorHome => _materialRoute(
        const _PlaceholderRoutePage(title: 'Instructor Home'),
        settings,
      ),
    _ => _materialRoute(const StartupView(), settings),
  };
}

MaterialPageRoute<dynamic> _materialRoute(Widget view, RouteSettings settings) {
  return MaterialPageRoute<dynamic>(
    builder: (_) => view,
    settings: settings,
  );
}

class _PlaceholderRoutePage extends StatelessWidget {
  const _PlaceholderRoutePage({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: const Center(
        child: Text('This flow will be migrated in the next phase.'),
      ),
    );
  }
}

