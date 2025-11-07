import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../widgets/bottom_nav_bar.dart'; // Import widget BottomNavBar

class ListEmptyScreen extends StatelessWidget {
  const ListEmptyScreen({super.key});

  // Giả lập hàm xử lý khi nhấn vào các icon trên Bottom Nav Bar
  void _onItemTapped(int index) {
    // In ra console để mô phỏng chuyển màn hình
    print('Nav item tapped: $index');
    // Ở ứng dụng thật, bạn sẽ dùng Navigator hoặc state management để chuyển màn hình
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        // Loại bỏ nút quay lại vì đây có thể là màn hình gốc
        // leading: IconButton(
        //   icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
        //   onPressed: () => Navigator.of(context).pop(),
        // ),
        title: const Text(
          'List', 
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Biểu tượng clipboard lớn
            Icon(
              FontAwesomeIcons.clipboardCheck, 
              size: 80, 
              color: Colors.blue.shade300
            ), 
            const SizedBox(height: 20),
            const Text(
              'No Task Yet!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            const SizedBox(height: 8),
            const Text(
              'Stay productive-addsomething to do',
              style: TextStyle(fontSize: 16, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
      
      // Sử dụng Bottom Navigation Bar vừa tạo
      bottomNavigationBar: TaskAppBottomNavBar(
        selectedIndex: 1, // Đang ở màn hình List (index 1)
        onItemTapped: _onItemTapped,
      ),
      
      // Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Mở màn hình Thêm công việc
          print('Add New Task Pressed from Empty State');
        },
        backgroundColor: Colors.blue.shade600,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white, size: 30),
        elevation: 8,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}