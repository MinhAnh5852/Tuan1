import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class TaskAppBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const TaskAppBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      // Độ cao của thanh dưới cùng
      height: 65,
      // Màu nền
      color: Colors.white,
      // Viền bo tròn nhẹ và bóng đổ
      shape: const CircularNotchedRectangle(),
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      elevation: 10,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: <Widget>[
          // Home
          IconButton(
            icon: Icon(
              FontAwesomeIcons.house,
              color: selectedIndex == 0 ? Colors.blue.shade600 : Colors.grey.shade600,
              size: 24,
            ),
            onPressed: () => onItemTapped(0),
          ),
          // List (Màn hình hiện tại)
          IconButton(
            icon: Icon(
              FontAwesomeIcons.listCheck,
              color: selectedIndex == 1 ? Colors.blue.shade600 : Colors.grey.shade600,
              size: 24,
            ),
            onPressed: () => onItemTapped(1),
          ),
          
          // Khoảng trống cho FAB (đã đặt ở giữa)
          const SizedBox(width: 40), 

          // Statistics (Thống kê)
          IconButton(
            icon: Icon(
              FontAwesomeIcons.chartPie,
              color: selectedIndex == 2 ? Colors.blue.shade600 : Colors.grey.shade600,
              size: 24,
            ),
            onPressed: () => onItemTapped(2),
          ),
          // Profile (Cá nhân)
          IconButton(
            icon: Icon(
              FontAwesomeIcons.user,
              color: selectedIndex == 3 ? Colors.blue.shade600 : Colors.grey.shade600,
              size: 24,
            ),
            onPressed: () => onItemTapped(3),
          ),
        ],
      ),
    );
  }
}