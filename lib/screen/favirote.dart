import 'package:dummy/provider/task_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final taskProvider = context.watch<TaskProvider>();

    final favoriteTasks = taskProvider.tasks
        .where((task) => task.favorite == true)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorite Tasks"),
      ),
      body: favoriteTasks.isEmpty
          ? const Center(
              child: Text("No Favorite Tasks"),
            )
          : ListView.builder(
              itemCount: favoriteTasks.length,
              itemBuilder: (context, index) {
                final task = favoriteTasks[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: const Icon(
                      Icons.favorite,
                      color: Colors.red,
                    ),
                    title: Text(task.title ?? ""),
                    subtitle: Text(task.subTitle ?? ""),
                  ),
                );
              },
            ),
    );
  }
}