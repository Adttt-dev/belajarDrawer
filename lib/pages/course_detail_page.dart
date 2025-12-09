import 'package:flutter/material.dart';

class CourseDetailPage extends StatelessWidget {
  final String code;
  final String title;

  const CourseDetailPage({super.key, required this.code, required this.title});

  @override
  Widget build(BuildContext context) {
    // !! Jangan pakai drawer di detail agar navigasi kembali terasa natural
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ), // Text
            Text(
              'Kode: $code',
              style: TextStyle(color: Colors.grey[700]),
            ), // Text
            SizedBox(height: 16),
            Text(
              'Deskripsi Singkat:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ), // Text
            SizedBox(height: 8),
            Text(
                'Deskripsi untuk mata kuliah $code. Mahasiswa akan mempelajari topik-topik inti...'),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                // contoh aksi: kembali
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back),
              label: Text('Kembali'),
            ), // ElevatedButton.icon
          ],
        ), // Column
      ), // Padding
    ); // Scaffold
  }
}