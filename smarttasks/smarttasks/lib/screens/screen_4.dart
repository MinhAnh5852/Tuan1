import 'package:flutter/material.dart';
import '../widget/header.dart';

class ConfirmScreen extends StatelessWidget {
  static const routeName = '/confirm';

  // Dữ liệu cuối cùng được truyền vào constructor
  final String email;
  final String verificationCode;
  final String newPassword;

  const ConfirmScreen({
    super.key,
    required this.email,
    required this.verificationCode,
    required this.newPassword,
  });

  // Nút Submit sẽ đưa người dùng về màn hình đầu tiên (Forget Password)
  void _submit(BuildContext context) {
    // Navigator.popUntil sẽ xóa tất cả các màn hình trên stack và quay về màn hình đầu tiên (route '/')
    Navigator.of(context).popUntil((route) => route.isFirst);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Xác nhận thành công! Quay về màn hình đầu.')),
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
              child: Text('Confirm', style: TextStyle(color: Colors.black, fontSize: 22, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 10),
            Center(
              child: const Text('We are here to help you!'),
            ),
            const SizedBox(height: 30),

            // Hiển thị dữ liệu đã nhận
            _buildDataDisplay(Icons.email_outlined, email),
            const SizedBox(height: 15),
            _buildDataDisplay(Icons.vpn_key_outlined, newPassword),
            const SizedBox(height: 15),
            _buildDataDisplay(Icons.lock_outline, '******'),

            const SizedBox(height: 50),

            // Nút Submit
            ElevatedButton(
              onPressed: () => _submit(context),
              child: const Text('Submit'),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  // Widget hiển thị dữ liệu mô phỏng như một input
  Widget _buildDataDisplay(IconData icon, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey),
          const SizedBox(width: 16),
          Text(
            value,
            style: const TextStyle(fontSize: 16, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
