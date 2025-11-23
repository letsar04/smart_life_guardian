import 'package:flutter/material.dart';
import 'package:smartlife_guardian/routes/app_routes.dart';
import 'package:smartlife_guardian/theme/app_theme.dart';

void main() {
  runApp(const SmartLifeGuardian());
}

class SmartLifeGuardian extends StatelessWidget {
  const SmartLifeGuardian({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartLife Guardian',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkGoldTheme,
      routes: AppRoutes.routes,
      initialRoute: '/',
    );
  }
}
