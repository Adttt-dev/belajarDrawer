import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _darkMode = false;
  bool _notifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      appBar: AppBar(title: Text('Settings')),
      body: ListView(
        children: [
          SwitchListTile(
            title: Text('Dark Mode (dummy)'),
            value: _darkMode,
            onChanged: (v) => setState(() => _darkMode = v),
          ), // SwitchListTile

          SwitchListTile(
            title: Text('Notifications'),
            value: _notifications,
            onChanged: (v) => setState(() => _notifications = v),
          ), // SwitchListTile
          
          ListTile(
            leading: Icon(Icons.restore),
            title: Text('Reset App (dummy)'),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Reset done (dummy).')),
              );
            },
          ), // ListTile
        ],
      ), // ListView
    ); // Scaffold
  }
}