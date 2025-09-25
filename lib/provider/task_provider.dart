import 'package:flutter/material.dart';
import 'package:task_manager/models/models_task.dart';

import '../services/task_services.dart';

class TaskProvider extends ChangeNotifier {
  final TaskService _service = TaskService();
  final List<Task> _tasks = [];

  List<Task> get tasks => _tasks;

  void loadTasks() async {
    final loaded = await _service.loadTasks();
    _tasks.clear();
    _tasks.addAll(loaded);
    notifyListeners();
  }

  void addTask(Task task) {
    _tasks.add(task);
    _save();
  }

  void updateTask(Task task) {
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      _tasks[index] = task;
      _save();
    }
  }

  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    _save();
  }

  void toggleComplete(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      _tasks[index].isCompleted = !_tasks[index].isCompleted;
      _save();
    }
  }

  void _save() {
    _service.saveTasks(_tasks);
    notifyListeners();
  }
}
