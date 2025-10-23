import 'package:flutter/material.dart';
import 'screen_tv.dart';

void main() {
  runApp(const AppQuanlyThuvien());
}

class AppQuanlyThuvien extends StatelessWidget {
  const AppQuanlyThuvien({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hệ thống Quản lý Thư viện',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Inter',
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
        ),
      ),
      home: const LibraryManagementScreen(),
    );
  }
}
