import 'package:flutter/material.dart';
import 'routes.dart';
import 'ui/styles/brand_theme.dart';

class OptcgApp extends StatelessWidget {
  const OptcgApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'OPTCG Tracker',
      theme: BrandTheme.dark(),
      routerConfig: router,
    );
  }
}
