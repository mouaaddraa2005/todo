import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../services/api_service.dart';

class TaskController extends ChangeNotifier{
  final TodoList _todoList;
  bool isLoading=false;
  bool hasError=false;

  TaskController(this._todoList);

  Future<void> loadTasks() async{
    isLoading =true;
    hasError=false;
    notifyListeners();
    try{
      final tasks=await ApiService.getTasks();
      _todoList.setTasks(tasks);
    }catch(e){
      hasError=true;
    }finally{
      isLoading=false;
      notifyListeners();
    }
  }

  Future<void> addTask(String title,String description) async{
    final todo=Todo(
      apiId: 0,
      title :title,
      description: description,
    );
    final created=await ApiService.createTask(todo);
     _todoList.addTask(created);
  }

  Future<void> deleteTask(int index,int apiId) async{
    await ApiService.deleteTask(apiId);
    _todoList.removeTask(index);
  }
  Future<void> toggleTask(int index,int apiId,bool isDone) async{
    final updated =await ApiService.toggleTaskStatus(apiId, !isDone);
    _todoList.updateTask(index, updated);
  }
}