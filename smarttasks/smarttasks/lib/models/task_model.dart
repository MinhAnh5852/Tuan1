import 'package:flutter/material.dart';

// Định nghĩa enum cho Mức độ ưu tiên
enum TaskPriority {
  low,
  medium,
  high,
}

// Lớp con cho Subtask
class Subtask {
  final String title;
  final bool isCompleted;

  Subtask({
    required this.title,
    required this.isCompleted,
  });

  // Factory constructor để tạo Subtask từ JSON
  factory Subtask.fromJson(Map<String, dynamic> json) {
    return Subtask(
      title: json['title'] as String,
      // API có thể trả về 1 (true) hoặc 0 (false)
      isCompleted: json['is_completed'] == 1,
    );
  }
}

// Lớp chính (Task Model)
class Task {
  final int id;
  final String title;
  final String status;
  final TaskPriority priority;
  final String category;
  final String description;
  final DateTime dueDate;
  final List<Subtask> subtasks;
  final List<String> attachments; // Tạm thời dùng List<String> cho tên file

  Task({
    required this.id,
    required this.title,
    required this.status,
    required this.priority,
    required this.category,
    required this.description,
    required this.dueDate,
    required this.subtasks,
    required this.attachments,
  });

  // Helper để chuyển đổi String status thành Color
  Color get statusColor {
    switch (status.toLowerCase()) {
      case 'in progress':
        return Colors.red.shade600;
      case 'pending':
        return Colors.amber.shade700;
      case 'completed':
        return Colors.green.shade600;
      default:
        return Colors.blueGrey;
    }
  }

  // Factory constructor để tạo Task từ JSON (Dùng cho API fetchTaskList)
  factory Task.fromJson(Map<String, dynamic> json) {
    // Xử lý subtasks (danh sách các map)
    final List<Subtask> parsedSubtasks = (json['subtasks'] as List? ?? [])
        .map((e) => Subtask.fromJson(e as Map<String, dynamic>))
        .toList();

    // Xử lý priority (chuyển đổi string thành TaskPriority enum)
    TaskPriority getPriority(String p) {
      switch (p.toLowerCase()) {
        case 'high':
          return TaskPriority.high;
        case 'medium':
          return TaskPriority.medium;
        default:
          return TaskPriority.low;
      }
    }

    return Task(
      id: json['id'] as int,
      title: json['title'] as String,
      status: json['status'] as String,
      priority: getPriority(json['priority'] as String),
      category: json['category'] as String,
      description: json['description'] as String,
      dueDate: DateTime.parse(json['due_date'] as String),
      subtasks: parsedSubtasks,
      attachments: (json['attachments'] as List? ?? [])
          .map((e) => e.toString())
          .toList(),
    );
  }

  // Factory constructor để tạo Task từ JSON chi tiết (Dùng cho API fetchTaskDetail)
  // Trong mock API, cấu trúc chi tiết có thể giống list, nhưng ta vẫn nên tách ra nếu API thật khác
  factory Task.fromDetailJson(Map<String, dynamic> json) {
    // Hiện tại, tạm thời sử dụng lại logic của fromJson
    return Task.fromJson(json);
  }
}

// --- MOCK DATA (Tạm thời cho TaskListScreen) ---

final List<Task> mockTasks = [
  Task(
    id: 1,
    title: 'Complete Android Project',
    status: 'In Progress',
    priority: TaskPriority.high,
    category: 'Work',
    description: 'Finish the UI, integrate API, and write documentation',
    dueDate: DateTime.parse('2024-03-26T14:00:00Z'),
    subtasks: [
      Subtask(title: 'Finish the UI', isCompleted: true),
      Subtask(title: 'Integrate API', isCompleted: false),
      Subtask(title: 'Write documentation', isCompleted: false),
    ],
    attachments: ['document_1.0.pdf'],
  ),
  Task(
    id: 2,
    title: 'Doctor Appointment 2',
    status: 'Pending',
    priority: TaskPriority.medium,
    category: 'Health',
    description: 'This task is related to Work. It needs to be completed',
    dueDate: DateTime.parse('2024-03-26T14:00:00Z'),
    subtasks: [
      Subtask(title: 'Call the doctor', isCompleted: true),
      Subtask(title: 'Prepare insurance documents', isCompleted: false),
    ],
    attachments: [],
  ),
  Task(
    id: 3,
    title: 'Meeting',
    status: 'Pending',
    priority: TaskPriority.low,
    category: 'Fitness',
    description: 'This task is related to Fitness. It needs to be completed',
    dueDate: DateTime.parse('2024-03-26T14:00:00Z'),
    subtasks: [
      Subtask(title: 'Confirm agenda', isCompleted: false),
    ],
    attachments: [],
  ),
];