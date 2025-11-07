import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/task_model.dart';
import 'package:flutter/foundation.dart'; // Để dùng kDebugMode

class TaskApiService {
  // Thay thế bằng Base URL API của bạn
  // Dùng mock.amock.io theo yêu cầu bài tập của bạn
  static const String _baseUrl = 'https://amock.io/api/researchUTH'; 

  // --- 1. GET: Lấy danh sách công việc ---
  Future<List<Task>> fetchTaskList() async {
    final url = Uri.parse('$_baseUrl/tasks');
    try {
      if (kDebugMode) {
        print('Fetching tasks from: $url');
      }
      final response = await http.get(url);

      if (response.statusCode == 200) {
        // Sử dụng json.decode từ 'dart:convert'
        final List<dynamic> jsonData = json.decode(response.body);
        
        // Kiểm tra cấu trúc dữ liệu và ánh xạ
        return jsonData.map((data) => Task.fromJson(data as Map<String, dynamic>)).toList();
      } else {
        // Xử lý lỗi HTTP khác 200
        if (kDebugMode) {
          print('Lỗi khi lấy danh sách (Status Code: ${response.statusCode})');
        }
        // Trả về danh sách rỗng nếu có lỗi xảy ra
        return []; 
      }
    } catch (e) {
      // Xử lý lỗi kết nối hoặc parsing JSON
      if (kDebugMode) {
        print('Lỗi kết nối/parsing JSON khi lấy danh sách: $e');
      }
      return [];
    }
  }

  // --- 2. GET: Lấy chi tiết công việc theo ID ---
  Future<Task> fetchTaskDetail(int taskId) async {
    final url = Uri.parse('$_baseUrl/task/$taskId');
    try {
      if (kDebugMode) {
        print('Fetching task detail for ID $taskId from: $url');
      }
      final response = await http.get(url);

      if (response.statusCode == 200) {
        // Sử dụng json.decode từ 'dart:convert'
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return Task.fromJson(jsonData); // SỬ DỤNG Task.fromJson
      } else {
        if (kDebugMode) {
          print('Lỗi khi lấy chi tiết (Status Code: ${response.statusCode})');
        }
        // Ném ra exception để màn hình chi tiết biết và hiển thị lỗi
        throw Exception('Failed to load task detail: ${response.statusCode}');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Lỗi kết nối/parsing JSON khi lấy chi tiết: $e');
      }
      throw Exception('Failed to connect or parse task detail: $e');
    }
  }

  // --- 3. DELETE: Xóa công việc ---
  Future<bool> deleteTask(int taskId) async {
    final url = Uri.parse('$_baseUrl/task/$taskId');
    try {
      if (kDebugMode) {
        print('Deleting task with ID $taskId at: $url');
      }
      // Dùng method DELETE
      final response = await http.delete(url);

      // API mock.amock.io thường trả về status 200 hoặc 204 cho DELETE thành công
      if (response.statusCode == 200 || response.statusCode == 204) {
        if (kDebugMode) {
          print('Xóa công việc ID $taskId thành công.');
        }
        return true;
      } else {
        if (kDebugMode) {
          print('Lỗi khi xóa công việc (Status Code: ${response.statusCode})');
        }
        return false;
      }
    } catch (e) {
      if (kDebugMode) {
        print('Lỗi kết nối khi xóa công việc: $e');
      }
      return false;
    }
  }
}