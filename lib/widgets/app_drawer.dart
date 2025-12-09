import 'package:flutter/material.dart';
import '../pages/home_page.dart';
import '../pages/profile_page.dart';
import '../pages/courses_page.dart';
import '../pages/settings_page.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  void _navigateTo(BuildContext context, Widget page) {
    Navigator.pop(context); // tutup drawer terlebih dahulu
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // UserAccountsDrawerHeader
          UserAccountsDrawerHeader(
            accountName: Text('Aditya Yudha'),
            accountEmail: Text('mahasiswa@kampus.ac.id'),
            currentAccountPicture: CircleAvatar(
              backgroundImage: AssetImage('assets/user.png'),
            ), // CircleAvatar
            decoration: BoxDecoration(color: Colors.indigo),
          ), // UserAccountsDrawerHeader

          ListTile(
            leading: Icon(Icons.home),
            title: Text('Home'),
            onTap: () => _navigateTo(context, HomePage()),
          ), // ListTile

          ListTile(
            leading: Icon(Icons.person),
            title: Text('Profile'),
            onTap: () => _navigateTo(context, ProfilePage()),
          ), // ListTile

          ListTile(
            leading: Icon(Icons.menu_book),
            title: Text('Courses'),
            onTap: () => _navigateTo(context, CoursesPage()),
          ), // ListTile

          ListTile(
            leading: Icon(Icons.settings),
            title: Text('Settings'),
            onTap: () => _navigateTo(context, SettingsPage()),
          ), // ListTile

          Divider(),

          ListTile(
            leading: Icon(Icons.info),
            title: Text('About'),
            onTap: () {
              Navigator.pop(context);
              showAboutDialog(
                context: context,
                applicationName: 'Student Dashboard',
                applicationVersion: '1.0.0',
                children: [
                  Text('Aplikasi contoh untuk belajar Drawer navigation.'),
                ],
              );
            },
          ), // ListTile

          ListTile(
            leading: Icon(Icons.logout),
            title: Text('Logout'),
            onTap: () {
              Navigator.pop(context);
              // dummy logout - hanya menampilkan snackbar
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Anda telah logout (dummy).')),
              );
            },
          ), // ListTile
        ],
      ), // ListView
    ); // Drawer
  }
}