import 'package:flutter/material.dart';
import 'package:smarttasks/models/task_model.dart'; // Nơi duy nhất chứa mockTasks
import 'package:smarttasks/widgets/task_card_widget.dart';
import 'package:smarttasks/screens/task_detail_screen.dart'; 

class TaskListScreen extends StatelessWidget {
  const TaskListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Lấy danh sách công việc từ mock data (tạm thời)
    // Sau này sẽ được thay thế bằng việc gọi TaskApiService
    final List<Task> tasks = mockTasks;

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text('To Do List'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: tasks.isEmpty
          // Nếu bạn có file empty_list_screen.dart, hãy dùng nó thay vì Text đơn giản này
          ? const Center(
              child: Text('No Tasks Yet! Stay productive.'), 
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: TaskCardWidget( 
                    task: task,
                    onTap: () {
                      // Xử lý khi nhấn vào thẻ công việc
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TaskDetailScreen(
                            // BẮT BUỘC: Thêm hai tham số đã bị thiếu
                            taskId: task.id, 
                            onTaskDeleted: () {
                              // Giả lập logic: Quay về màn hình danh sách sau khi xóa
                              // Trong ứng dụng thật, bạn sẽ cần gọi lại API để làm mới danh sách
                              Navigator.pop(context);
                            },
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}