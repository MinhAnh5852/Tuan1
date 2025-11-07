import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:smarttasks/models/task_model.dart';
import 'package:smarttasks/services/task_api_service.dart';

// Class chính (StatefulWidget)
class TaskDetailScreen extends StatefulWidget {
  // id của công việc để gọi API chi tiết
  final int taskId;
  // Callback khi công việc bị xóa (để refresh màn hình list)
  final VoidCallback onTaskDeleted;

  const TaskDetailScreen({
    Key? key,
    required this.taskId,
    required this.onTaskDeleted,
  }) : super(key: key);

  @override
  State<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

// State class cho màn hình chi tiết
class _TaskDetailScreenState extends State<TaskDetailScreen> {
  Task? _currentTask;
  bool _isLoading = true;
  bool _hasError = false;
  final TaskApiService _apiService = TaskApiService();

  @override
  void initState() {
    super.initState();
    _fetchTaskDetail();
  }

  // Hàm gọi API để lấy chi tiết công việc
  Future<void> _fetchTaskDetail() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      // Gọi API chi tiết
      final task = await _apiService.fetchTaskDetail(widget.taskId);
      setState(() {
        _currentTask = task;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _hasError = true;
        _isLoading = false;
        debugPrint('Error fetching task detail: $e');
      });
    }
  }

  // Hàm xây dựng các chi tiết nhỏ trong màn hình (Tương tự như Task Card Detail)
  Widget _buildDetailItem({
    required IconData icon,
    required String label,
    required String value,
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Colors.grey.shade600),
          const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.grey),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: color ?? Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper để lấy màu ưu tiên
  Color _getPriorityColor(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.high:
        return Colors.red.shade600;
      case TaskPriority.medium:
        return Colors.amber.shade700;
      case TaskPriority.low:
        return Colors.green.shade600;
    }
  }

  // Helper để lấy tên ưu tiên (dịch sang tiếng Việt)
  String _getPriorityLabel(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.high:
        return 'Cao';
      case TaskPriority.medium:
        return 'Trung bình';
      case TaskPriority.low:
        return 'Thấp';
    }
  }

  @override
  Widget build(BuildContext context) {
    // Đảm bảo widget này chỉ hiển thị sau khi đã tải xong task
    final Task? task = _currentTask;

    return Scaffold(
      appBar: AppBar(
        title: Text(task?.title ?? 'Task Detail'),
        actions: [
          // Nút XÓA
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              // TODO: 1. Thêm AlertDialog xác nhận xóa
              // TODO: 2. Gọi API xóa
              if (task == null) return;
              try {
                await _apiService.deleteTask(task.id);
                // Quay lại màn hình trước và thông báo đã xóa thành công
                widget.onTaskDeleted();
                Navigator.of(context).pop();
              } catch (e) {
                // Hiển thị thông báo lỗi
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Không thể xóa công việc. Vui lòng thử lại.')),
                );
              }
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _hasError
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Đã xảy ra lỗi khi tải chi tiết.'),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: _fetchTaskDetail,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Thử lại'),
                      ),
                    ],
                  ),
                )
              : task != null
                  ? SingleChildScrollView(
                      padding: const EdgeInsets.all(16.0),
                      child: _buildTaskDetails(task),
                    )
                  : const Center(child: Text('Không tìm thấy công việc.')),
    );
  }

  // Widget xây dựng nội dung chi tiết của Task
  Widget _buildTaskDetails(Task task) {
    // Lấy trạng thái đã hoàn thành hay chưa
    final bool isCompleted = task.status.toLowerCase() == 'completed';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // --- Phần Tiêu đề và Mô tả ---
        Text(
          task.title,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          task.description,
          style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
        ),
        const Divider(height: 32),

        // --- Phần Chi tiết (Detail Items) ---
        // 1. Ngày đến hạn
        _buildDetailItem(
          icon: Icons.calendar_today_outlined,
          label: 'Ngày đến hạn',
          value: DateFormat('HH:mm, dd/MM/yyyy').format(task.dueDate),
        ),

        // 2. Mức độ ưu tiên
        _buildDetailItem(
          icon: Icons.flag,
          label: 'Ưu tiên',
          value: _getPriorityLabel(task.priority),
          color: _getPriorityColor(task.priority),
        ),

        // 3. Trạng thái (Status)
        _buildDetailItem(
          icon: Icons.check_circle_outline,
          label: 'Trạng thái',
          value: isCompleted ? 'Hoàn thành' : 'Đang thực hiện',
          color: isCompleted ? Colors.green : Colors.orange,
        ),
        
        const Divider(height: 32),

        // --- Phần Subtasks ---
        const Text(
          'Công việc phụ (Subtasks)',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        if (task.subtasks.isEmpty)
          const Text('Không có công việc phụ nào.')
        else
          ...task.subtasks.map((subtask) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Row(
                  children: [
                    Icon(
                      subtask.isCompleted
                          ? Icons.check_box
                          : Icons.check_box_outline_blank,
                      color: subtask.isCompleted ? Colors.green : Colors.grey,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      subtask.title,
                      style: TextStyle(
                        decoration: subtask.isCompleted
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              )).toList(),

        const Divider(height: 32),

        // --- Phần Attachments ---
        const Text(
          'Tài liệu đính kèm (Attachments)',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        if (task.attachments.isEmpty)
          const Text('Không có tài liệu đính kèm.')
        else
          ...task.attachments.map((file) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Row(
                  children: [
                    const Icon(Icons.attachment, size: 20, color: Colors.blue),
                    const SizedBox(width: 8),
                    Text(
                      file,
                      style: const TextStyle(
                        color: Colors.blue,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
              )).toList(),
      ],
    );
  }
}