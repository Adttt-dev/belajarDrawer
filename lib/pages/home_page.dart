import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      appBar: AppBar(title: Text('Home')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              child: ListTile(
                leading: Icon(Icons.school, size: 40),
                title: Text('Welcome, Mahasiswa!'),
                subtitle: Text('Selamat belajar Flutter Drawer Navigation.'),
              ), // ListTile
            ), // Card
            SizedBox(height: 16),
            Expanded(
              child: Center(
                child: Text(
                  'Gunakan Drawer (tap ikon \u2261 di kiri atas) untuk navigasi.',
                  textAlign: TextAlign.center,
                ), // Text
              ), // Center
            ), // Expanded
          ],
        ), // Column
      ), // Padding
    ); // Scaffold
  }
}