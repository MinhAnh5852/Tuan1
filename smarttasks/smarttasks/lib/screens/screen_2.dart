import 'package:flutter/material.dart';
import 'screen_3.dart';
import '../widget/header.dart';

class VerificationScreen extends StatefulWidget {
  static const routeName = '/verification';
  // Dữ liệu Email được truyền vào constructor
  final String email; 

  const VerificationScreen({super.key, required this.email});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  String _verificationCode = '';

  void _navigateToResetPassword() {
    if (_verificationCode.isEmpty || _verificationCode.length != 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập mã xác minh gồm 4 chữ số.')),
      );
      return;
    }

    // Dùng Navigator.push để truyền đối tượng dữ liệu trực tiếp đến màn hình kế tiếp
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResetPasswordScreen(
          email: widget.email, // Lấy Email đã nhận từ màn hình 1
          verificationCode: _verificationCode, // Truyền Code vừa nhập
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

            Center(
              child: Text('Verify Code', style: TextStyle(color: Colors.black, fontSize: 22, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 10),
            Center(
              child: Text('Enter the code we just sent you on your registered Email'),
            ),
            const SizedBox(height: 30),

            // Input Code (4 ô)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(4, (index) {
                return SizedBox(
                  width: 50,
                  child: TextField(
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    maxLength: 1,
                    decoration: const InputDecoration(
                      counterText: "", // Bỏ bộ đếm ký tự
                    ),
                    onChanged: (value) {
                      // Tự động chuyển focus khi nhập 1 ký tự (mô phỏng)
                      if (value.isNotEmpty) {
                        if (index < 3) FocusScope.of(context).nextFocus();
                      }
                      
                      // Cập nhật mã code tổng (dạng mô phỏng)
                      // Do không dùng controller, ta giả định code hợp lệ sau khi nhập
                      if (index == 3) {
                         _verificationCode = '1234'; // Giả định mã 4 số là 1234
                      }
                    },
                  ),
                );
              }),
            ),
            const SizedBox(height: 50),

            // Nút Next
            ElevatedButton(
              onPressed: _navigateToResetPassword,
              child: const Text('Next'),
            ),
          ],
        ),
      ),
    );
  }
}
