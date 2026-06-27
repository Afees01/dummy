import 'package:dummy/model/Task_model.dart';
import 'package:dummy/provider/task_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddTaskScreen extends StatefulWidget {
  final TaskModel? task;

  const AddTaskScreen({
    super.key,
    this.task,
  });

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController title = TextEditingController();
  final TextEditingController sub = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.task != null) {
      title.text = widget.task!.title ?? "";
      sub.text = widget.task!.subTitle ?? "";
    }
  }

  @override
  void dispose() {
    title.dispose();
    sub.dispose();
    super.dispose();
  }

  Future<void> saveTask() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      if (widget.task == null) {
        // ADD
        await context.read<TaskProvider>().addTask(
              title.text.trim(),
              sub.text.trim(),
            );
      } else {
        // UPDATE
        final updatedTask = TaskModel(
          id: widget.task!.id,
          title: title.text.trim(),
          subTitle: sub.text.trim(),
          favorite: widget.task!.favorite,
          isDeleted: widget.task!.isDeleted,
        );

        await context.read<TaskProvider>().updateTask(updatedTask);
      }

      if (mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.task == null ? "Add Task" : "Update Task"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: title,
                decoration: const InputDecoration(
                  labelText: "Title",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? "Enter title" : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: sub,
                decoration: const InputDecoration(
                  labelText: "Subtitle",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? "Enter subtitle" : null,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: saveTask,
                  child: Text(
                    widget.task == null ? "Save" : "Update",
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}