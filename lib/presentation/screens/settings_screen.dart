import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            ListTile(title: Text('Account')),
            ListTile(title: Text('Security')),
            ListTile(title: Text('Backup & Restore')),
            ListTile(title: Text('About')),
          ],
        ),
      ),
    );
  }
}
