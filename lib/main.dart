import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'services/cms_service.dart';
import 'services/seo_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    usePathUrlStrategy();
  }

  final cmsService = CmsService();
  await cmsService.loadAll();

  runApp(
    MultiProvider(
      providers: [
        Provider<CmsService>.value(value: cmsService),
        Provider<SeoService>(create: (_) => SeoService()),
      ],
      child: const VitalApp(),
    ),
  );
}
