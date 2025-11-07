import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/task_model.dart';

// Widget đại diện cho một thẻ công việc trong danh sách
class TaskCardWidget extends StatelessWidget {
  final Task task;
  final VoidCallback onTap;

  const TaskCardWidget({
    Key? key,
    required this.task,
    required this.onTap,
  }) : super(key: key);

  // Helper để lấy màu sắc ưu tiên
  // Đã xóa default vì đã bao phủ tất cả case của enum TaskPriority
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

  // Helper để lấy màu nền dựa trên trạng thái
  Color _getBackgroundColor(String status) {
    switch (status.toLowerCase()) {
      case 'in progress':
        return Colors.pink.shade50;
      case 'pending':
        return Colors.yellow.shade50;
      case 'completed':
        return Colors.lightGreen.shade50;
      default:
        return Colors.white;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isCompleted = task.status.toLowerCase() == 'completed';
    final Color priorityColor = _getPriorityColor(task.priority);
    final Color backgroundColor = _getBackgroundColor(task.status);

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16.0),
        margin: const EdgeInsets.only(bottom: 8.0),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 3,
              offset: const Offset(0, 2),
            ),
          ],
          border: Border(
            left: BorderSide(
              color: priorityColor,
              width: 5,
            ),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ô Checkbox (Dựa trên trạng thái)
            Checkbox(
              value: isCompleted,
              onChanged: (bool? newValue) {
                // TODO: Xử lý cập nhật trạng thái
              },
              activeColor: priorityColor,
            ),
            const SizedBox(width: 8),

            // Nội dung chính
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tiêu đề
                  Text(
                    task.title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      decoration: isCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                      color: isCompleted ? Colors.grey : Colors.black87,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  const SizedBox(height: 4),

                  // Mô tả (Hiển thị ngắn gọn)
                  Text(
                    task.description,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.black54,
                      decoration: isCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                  const SizedBox(height: 8),

                  // Chi tiết (Trạng thái và Ngày đến hạn)
                  Row(
                    children: [
                      // Trạng thái
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: task.statusColor.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          task.status,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: task.statusColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),

                      // Ngày đến hạn
                      Icon(Icons.access_time,
                          size: 14, color: Colors.grey.shade600),
                      const SizedBox(width: 4),
                      Text(
                        DateFormat('HH:mm dd-MM').format(task.dueDate),
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}