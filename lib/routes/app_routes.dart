import 'package:flutter/material.dart';
import 'package:smartlife_guardian/presentation/screens/dashboard_screen.dart';
import 'package:smartlife_guardian/presentation/screens/tasks_screen.dart';
import 'package:smartlife_guardian/presentation/screens/vault_screen.dart';
import 'package:smartlife_guardian/presentation/screens/settings_screen.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    '/': (context) => const DashboardScreen(),
    '/tasks': (context) => const TasksScreen(),
    '/vault': (context) => const VaultScreen(),
    '/settings': (context) => const SettingsScreen(),
  };
}
