import 'package:dummy/model/Task_model.dart';
import 'package:firebase_database/firebase_database.dart';

class TaskService {
  final DatabaseReference _db = FirebaseDatabase.instance.ref("Task");

  Future<void> addTask(TaskModel task) async {
    final ref = _db.push();

    await ref.set(task.toJson());
  }

  Future<List<TaskModel>> getTasks() async {
    final snapshot = await _db.get();

    List<TaskModel> list = [];

    if (!snapshot.exists) return list;

    final data = Map<String, dynamic>.from(snapshot.value as Map);

    data.forEach((key, value) {
      if (value is Map) {
        final task = TaskModel.fromJson(
          key,
          Map<String, dynamic>.from(value),
        );

        if (!(task.isDeleted ?? false)) {
          list.add(task);
        }
      }
    });

    list.sort(
      (a, b) => (a.createdAt ?? 0).compareTo(b.createdAt ?? 0),
    );

    return list.reversed.toList();
  }

  Future<void> deleteTask(String id) async {
    await _db.child(id).update({
      "isDeleted": true,
    });
  }

  Future<void> updateTask(TaskModel task) async {
    if (task.id == null || task.id!.isEmpty) {
      throw Exception("Task ID is null or empty");
    }

    await _db.child(task.id!).update(task.toJson());
  }

  Future<void> toggleFavorite(TaskModel task) async {
    await _db.child(task.id!).update({
      "favorite": !(task.favorite ?? false),
    });
  }
}
