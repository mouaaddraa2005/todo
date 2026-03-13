import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/todo.dart';

class ApiService {
  static const baseUrl = "https://todoapp-fwgg.onrender.com/api/v1";
  static const _timeout = Duration(seconds: 60);

  // GET all tasks
  static Future<List<Todo>> getTasks({int page = 0, int size = 50}) async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/tasks?page=$page&size=$size"),
      ).timeout(_timeout);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List content = data['content'];
        return content.map((e) => Todo.fromJson(e)).toList();
      }
      throw Exception("Failed to load tasks (${response.statusCode})");
    } on SocketException {
      throw Exception("No internet connection");
    } on TimeoutException {
      throw Exception("Connection timeout");
    }
  }

  // CREATE task
  static Future<Todo> createTask(Todo todo) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/tasks"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(todo.toJson()),
      ).timeout(_timeout);

      if (response.statusCode == 201) {
        return Todo.fromJson(jsonDecode(response.body));
      }
      throw Exception("Failed to create task (${response.statusCode})");
    } on SocketException {
      throw Exception("No internet connection");
    } on TimeoutException {
      throw Exception("Connection timeout");
    }
  }

  // DELETE task
  static Future<void> deleteTask(int id) async {
    try {
      final response = await http.delete(
        Uri.parse("$baseUrl/tasks/$id"),
      ).timeout(_timeout);

      if (response.statusCode != 204) {
        throw Exception("Failed to delete task (${response.statusCode})");
      }
    } on SocketException {
      throw Exception("No internet connection");
    } on TimeoutException {
      throw Exception("Connection timeout");
    }
  }

  // UPDATE task
  static Future<Todo> updateTask(Todo todo) async {
    try {
      final response = await http.put(
        Uri.parse("$baseUrl/tasks/${todo.apiId}"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "task": todo.title,
          "description": todo.description,
        }),
      ).timeout(_timeout);

      if (response.statusCode == 200) {
        return Todo.fromJson(jsonDecode(response.body));
      }
      throw Exception("Failed to update task (${response.statusCode})");
    } on SocketException {
      throw Exception("No internet connection");
    } on TimeoutException {
      throw Exception("Connection timeout");
    }
  }

  // PATCH toggle done
  static Future<Todo> toggleTaskStatus(int id, bool done) async {
    try {
      final response = await http.patch(
        Uri.parse("$baseUrl/tasks/status/$id"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"done": done}),
      ).timeout(_timeout);

      if (response.statusCode == 200) {
        return Todo.fromJson(jsonDecode(response.body));
      }
      throw Exception("Failed to toggle task (${response.statusCode})");
    } on SocketException {
      throw Exception("No internet connection");
    } on TimeoutException {
      throw Exception("Connection timeout");
    }
  }
}