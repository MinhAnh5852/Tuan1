import 'package:flutter/material.dart';
import 'screens/screen_1.dart';
import 'screens/screen_2.dart';
import 'screens/screen_3.dart';
import 'screens/screen_4.dart';

void main() {
  runApp(const SmartTasks());
}

class SmartTasks extends StatelessWidget {
  const SmartTasks({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Navigation & Data Passing Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF007BFF), // Màu xanh dương cho các nút chính
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.blue)
            .copyWith(secondary: const Color(0xFF5A5A5A)),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          color: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Color(0xFF007BFF)), // Icon màu xanh
          titleTextStyle: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.grey.shade100,
          contentPadding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF007BFF),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
            textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            elevation: 2,
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        // Màn hình 1: Nhập Email
        '/': (context) => const ForgetPasswordScreen(), 
        // Màn hình 2: Xác minh Code
        // CẦN PHẢI TRUYỀN DỮ LIỆU ĐƯỢC GỬI QUA 'arguments' VÀO CONSTRUCTOR CỦA VerificationScreen.
        VerificationScreen.routeName: (context) {
          final email = ModalRoute.of(context)!.settings.arguments as String? ?? 'default_email@uth.edu.vn';
          return VerificationScreen(email: email);
        },
        
        // Màn hình 3: Đặt lại Mật khẩu
        ResetPasswordScreen.routeName: (context) => const ResetPasswordScreen(email: 'default@email.com', verificationCode: '0000'), // Đặt giá trị mặc định cho route tĩnh
        
        // Màn hình 4: Xác nhận (Final)
        ConfirmScreen.routeName: (context) => const ConfirmScreen(email: 'default@email.com', verificationCode: '0000', newPassword: 'password'), // Đặt giá trị mặc định cho route tĩnh
      },
    );
  }
}
