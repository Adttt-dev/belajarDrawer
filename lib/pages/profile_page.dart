import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      appBar: AppBar(title: Text('Profile')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('assets/user.png'),
            ), // CircleAvatar
            SizedBox(height: 12),
            Text(
              'Aditya Yudha',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ), // Text
            Text('mahasiswa@kampus.ac.id'),
            SizedBox(height: 24),
            Card(
              child: ListTile(
                leading: Icon(Icons.info_outline),
                title: Text('NIM'),
                subtitle: Text('1234567890'),
              ), // ListTile
            ), // Card
            Card(
              child: ListTile(
                leading: Icon(Icons.calendar_today),
                title: Text('Angkatan'),
                subtitle: Text('2023'),
              ), // ListTile
            ), // Card
          ],
        ), // Column
      ), // Padding
    ); // Scaffold
  }
}