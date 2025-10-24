import 'package:flutter/material.dart';
import 'screen_2.dart';
import '../widget/header.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  String _email = '';

  void _navigateToVerification() {
    if (_email.isEmpty || !_email.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email không hợp lệ.')),
      );
      return;
    }
    //Truyền dữ liệu
    Navigator.pushNamed(
      context,
      VerificationScreen.routeName,
      arguments: _email, // Dữ liệu Email được truyền đi
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false, // Bỏ nút Back ở màn hình đầu tiên
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const UTHHeaderWidget(),
            const SizedBox(height: 40),

            // Tiêu đề
            Center(
              child: Text('Forget Password?', style: TextStyle(color: Colors.black, fontSize: 22, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 10),
            Center(
              child: const Text('Enter your Email, we will send you a verification code.'),
            ),
            const SizedBox(height: 30),
            // Input Email
            TextField(
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                hintText: 'Your Email',
                prefixIcon: Icon(Icons.email_outlined, color: Colors.grey),
              ),
              onChanged: (value) {
                _email = value;
              },
            ),
            const SizedBox(height: 50),

            // Nút Next
            ElevatedButton(
              onPressed: _navigateToVerification,
              child: const Text('Next'),
            ),
          ],
        ),
      ),
    );
  }
}
