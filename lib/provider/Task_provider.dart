import 'package:dummy/model/Task_model.dart';
import 'package:flutter/material.dart';
import '../services/task_service.dart';

class TaskProvider extends ChangeNotifier {
  final TaskService service = TaskService();

  List<TaskModel> tasks = [];

  Future<void> loadTasks() async {
    tasks = await service.getTasks();
    notifyListeners();
  }

  Future<void> addTask(String title, String subTitle) async {
   final task = TaskModel(
  title: title,
  subTitle: subTitle,
  favorite: false,
  isDeleted: false,
  createdAt: DateTime.now().millisecondsSinceEpoch,
);


    await service.addTask(task);

    await loadTasks();
  }

  Future<void> updateTask(TaskModel task) async {
    await service.updateTask(task);

    await loadTasks();
  }

Future<void> deleteTask(String id) async {
  await service.deleteTask(id);
  await loadTasks();
}

Future<void> toggleFavorite(TaskModel task) async {
  await service.toggleFavorite(task);
  await loadTasks();
}
}