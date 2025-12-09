import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';
import 'course_detail_page.dart';

class CoursesPage extends StatelessWidget {
  final List<Map<String, String>> courses = const [
    {'code': 'IF101', 'title': 'Pemrograman Dasar'},
    {'code': 'IF202', 'title': 'Struktur Data'},
    {'code': 'IF303', 'title': 'Basis Data'},
    {'code': 'IF404', 'title': 'Rekayasa Perangkat Lunak'},
    {'code': 'IF505', 'title': 'Pemrosesan Data Terdistribusi'},
  ];

  const CoursesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      appBar: AppBar(title: Text('Courses')),
      body: ListView.separated(
        padding: EdgeInsets.all(8),
        itemCount: courses.length,
        separatorBuilder: (_, __) => Divider(),
        itemBuilder: (context, index) {
          final c = courses[index];
          return ListTile(
            leading: CircleAvatar(
              child: Text(c['code']!.split('IF').last),
            ), // CircleAvatar
            title: Text(c['title']!),
            subtitle: Text(c['code']!),
            trailing: Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      CourseDetailPage(code: c['code']!, title: c['title']!),
                ), // // MaterialPageRoute
              );
            },
          ); // ListTile
        },
      ), // ListView.separated
    ); // Scaffold
  }
}