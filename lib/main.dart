import 'package:flutter/material.dart';
import 'package:belajardrawer/pages/home_page.dart';
import 'package:belajardrawer/pages/profile_page.dart';
import 'package:belajardrawer/pages/courses_page.dart';
import 'package:belajardrawer/pages/settings_page.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  static const String title = 'Student Dashboard';

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: title,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      // initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),
        '/profile': (context) => ProfilePage(),
        '/courses': (context) => CoursesPage(),
        '/settings': (context) => SettingsPage(),
        // CourseDetail uses MaterialPageRoute with args
      },
    ); // MaterialApp
  }
}