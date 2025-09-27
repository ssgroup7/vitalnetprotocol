import 'package:flutter/material.dart';

import 'shell/shell_scaffold.dart';
import 'views/home_page.dart';
import 'views/contract_page.dart';
import 'views/whitepaper_page.dart';

enum VitalRoute { home, contract, whitepaper }

final _vitalRouterDelegate = _VitalRouterDelegate();
final vitalRouterDelegate = _vitalRouterDelegate;
final vitalRouteInformationParser = _VitalRouteInformationParser();

class _VitalRouteInformationParser extends RouteInformationParser<VitalRoute> {
  @override
  Future<VitalRoute> parseRouteInformation(
      RouteInformation routeInformation) async {
    final uri = routeInformation.uri;
    switch (uri.path) {
      case '/contract':
        return VitalRoute.contract;
      case '/whitepaper':
        return VitalRoute.whitepaper;
      case '/':
        return VitalRoute.home;
    }
    // Fallback to home if path is unrecognized
    // (should be unreachable due to switch above but keeps analyzer happy)
    // ignore: dead_code
    return VitalRoute.home;
  }

  @override
  RouteInformation restoreRouteInformation(VitalRoute configuration) {
    switch (configuration) {
      case VitalRoute.contract:
        return RouteInformation(uri: Uri(path: '/contract'));
      case VitalRoute.whitepaper:
        return RouteInformation(uri: Uri(path: '/whitepaper'));
      case VitalRoute.home:
        return RouteInformation(uri: Uri(path: '/'));
    }
  }
}

class _VitalRouterDelegate extends RouterDelegate<VitalRoute>
    with ChangeNotifier, PopNavigatorRouterDelegateMixin<VitalRoute> {
  VitalRoute _route = VitalRoute.home;

  @override
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  VitalRoute? get currentConfiguration => _route;

  void setRoute(VitalRoute route) {
    _route = route;
    notifyListeners();
  }

  @override
  Future<void> setNewRoutePath(VitalRoute configuration) async {
    _route = configuration;
  }

  @override
  Widget build(BuildContext context) {
    Widget page;
    switch (_route) {
      case VitalRoute.contract:
        page = const ContractPage();
        break;
      case VitalRoute.whitepaper:
        page = const WhitepaperPage();
        break;
      case VitalRoute.home:
        page = const HomePage();
        break;
    }

    // Wrap the shell in a Navigator so that an Overlay exists for tooltips,
    // menus, and other portal-based widgets on web.
    return Navigator(
      key: navigatorKey,
      pages: [
        MaterialPage(
          child: ShellScaffold(
            selected: _route,
            onSelected: setRoute,
            child: page,
          ),
        ),
      ],
      onPopPage: (route, result) {
        if (!route.didPop(result)) {
          return false;
        }
        return true;
      },
    );
  }
}
