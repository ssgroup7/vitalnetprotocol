import 'package:flutter/material.dart';
import 'router.dart';
import 'theme.dart';

class VitalApp extends StatelessWidget {
  const VitalApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = buildVitalTheme();
    return MaterialApp.router(
      title: 'Vital Network',
      theme: theme,
      debugShowCheckedModeBanner: false,
      routerDelegate: vitalRouterDelegate,
      routeInformationParser: vitalRouteInformationParser,
      routeInformationProvider: PlatformRouteInformationProvider(
        initialRouteInformation: RouteInformation(uri: Uri(path: '/')),
      ),
    );
  }
}
