import 'package:flutter/material.dart';
import 'presentation/screens/dashboard_screen.dart';
import 'presentation/screens/tasks_screen.dart';
import 'presentation/screens/vault_screen.dart';
import 'presentation/screens/settings_screen.dart';


class Routes {
static const dashboard = '/';
static const tasks = '/tasks';
static const vault = '/vault';
static const settings = '/settings';
}


final Map<String, WidgetBuilder> appRoutes = {
Routes.dashboard: (context) => const DashboardScreen(),
Routes.tasks: (context) => const TasksScreen(),
Routes.vault: (context) => const VaultScreen(),
Routes.settings: (context) => const SettingsScreen(),
};