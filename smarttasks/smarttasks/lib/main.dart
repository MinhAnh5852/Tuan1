import 'package:flutter/material.dart';
import 'screens/empty_task_list_screen.dart'; // Import màn hình rỗng của bạn

void main() {
  runApp(const TaskApp());
}

class TaskApp extends StatelessWidget {
  const TaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Manager',
      debugShowCheckedModeBanner: false, // Tắt banner debug
      theme: ThemeData(
        // Định nghĩa theme chung cho ứng dụng
        primarySwatch: Colors.blue,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        fontFamily: 'Roboto', // Có thể thay đổi font chữ theo ý muốn
        appBarTheme: const AppBarTheme(
          color: Colors.white,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      // Màn hình khởi đầu là màn hình danh sách rỗng
      home: const ListEmptyScreen(), 
    );
  }
}