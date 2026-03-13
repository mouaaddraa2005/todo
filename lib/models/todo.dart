import 'package:flutter/material.dart';

class Todo {
  final int apiId;
  final String title;
  final String? description;
  final bool isDone;

  Todo({
    required this.apiId,
    required this.title,
    this.description,
    this.isDone = false,
  });

  factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(
      apiId: json['id'],
      title: json['task'],
      description: json['description'],
      isDone: json['done'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "task": title,
      "description": description,
      "done": isDone,
    };
  }
}

class TodoList extends ChangeNotifier {
  final List<Todo> _todos = [];

  List<Todo> get todos => _todos;

  bool get isEmpty => _todos.isEmpty;

  void setTasks(List<Todo> tasks) {
    _todos.clear();
    _todos.addAll(tasks);
    notifyListeners();
  }

  void addTask(Todo todo) {
    _todos.insert(0, todo);
    notifyListeners();
  }

  void removeTask(int index) {
    _todos.removeAt(index);
    notifyListeners();
  }

  void updateTask(int index, Todo todo) {
    _todos[index] = todo;
    notifyListeners();
  }
}