import 'package:flutter/material.dart';
import 'screen_4.dart';
import '../widget/header.dart';

class ResetPasswordScreen extends StatefulWidget {
  static const routeName = '/reset-password';
  
  // Dữ liệu Email và Code được truyền vào constructor
  final String email;
  final String verificationCode;

  const ResetPasswordScreen({
    super.key,
    required this.email,
    required this.verificationCode,
  });

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  String _newPassword = '';
  String _confirmPassword = '';

  void _navigateToConfirm() {
    if (_newPassword.isEmpty || _newPassword != _confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Mật khẩu không được để trống hoặc không khớp.')),
      );
      return;
    }

    // Truyền tất cả dữ liệu thu thập được đến màn hình cuối cùng
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ConfirmScreen(
          email: widget.email,
          verificationCode: widget.verificationCode,
          newPassword: _newPassword, // Truyền mật khẩu mới
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const UTHHeaderWidget(),
            const SizedBox(height: 40),

            // Tiêu đề
            Center(
              child: Text('Create new password', style: TextStyle(color: Colors.black, fontSize: 22, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 10),
            Center(
              child: const Text('Your new password must be different from previously used password.'),
            ),
            const SizedBox(height: 30),

            // Input Mật khẩu mới
            TextField(
              obscureText: true,
              decoration: const InputDecoration(
                hintText: 'Password',
                prefixIcon: Icon(Icons.lock_outline, color: Colors.grey),
              ),
              onChanged: (value) {
                _newPassword = value;
              },
            ),
            const SizedBox(height: 15),

            // Input Xác nhận mật khẩu
            TextField(
              obscureText: true,
              decoration: const InputDecoration(
                hintText: 'Confirm Password',
                prefixIcon: Icon(Icons.lock_outline, color: Colors.grey),
              ),
              onChanged: (value) {
                _confirmPassword = value;
              },
            ),
            const SizedBox(height: 50),

            // Nút Next
            ElevatedButton(
              onPressed: _navigateToConfirm,
              child: const Text('Next'),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
