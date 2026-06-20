import 'package:flutter/material.dart';

import 'app_locator.dart';
import 'app_router.dart';
import 'app_routes.dart';

class AacsmsApp extends StatelessWidget {
  const AacsmsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AACSMS',
      debugShowCheckedModeBanner: false,
      navigatorKey: locator<NavigationService>().navigatorKey,
      onGenerateRoute: generateRoute,
      initialRoute: AppRoutes.startup,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 17, 40, 77),
        ),
        useMaterial3: true,
      ),
    );
  }
}

