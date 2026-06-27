import 'package:dummy/provider/auth_provider.dart';
import 'package:dummy/provider/task_provider.dart';
import 'package:dummy/screen/add_taskscreen.dart';
import 'package:dummy/screen/favirote.dart';
import 'package:dummy/screen/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<TaskProvider>().loadTasks();
    });
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final taskProvider = context.watch<TaskProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text("Welcome ${authProvider.user?.displayName ?? ""}"),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const FavoriteScreen(),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await authProvider.logout();

              if (context.mounted) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LoginScreen(),
                  ),
                );
              }
            },
          ),
        ],
      ),
      body: taskProvider.tasks.isEmpty
          ? const Center(
              child: Text("No Tasks"),
            )
          : ListView.builder(
            
              itemCount: taskProvider.tasks.length,
              itemBuilder: (context, index) {
                final task = taskProvider.tasks[index];


                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    title: Text(task.title ?? ""),
                    subtitle: Text(task.subTitle ?? ""),
                    leading: IconButton(
                      icon: Icon(
                        task.favorite ?? false
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color:
                            task.favorite ?? false ? Colors.red : Colors.grey,
                      ),
                      onPressed: () async {
                        await taskProvider.toggleFavorite(task);
                      },
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.edit,
                            color: Colors.blue,
                          ),
                          onPressed: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => AddTaskScreen(
                                  task: task,
                                ),
                              ),
                            );

                            if (context.mounted) {
                              taskProvider.loadTasks();
                            }
                          },
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: Colors.red,
                          ),
                          onPressed: () async {
                            await taskProvider.deleteTask(task.id!);

                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Task Deleted"),
                                ),
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddTaskScreen(),
            ),
          );

          if (context.mounted) {
            taskProvider.loadTasks();
          }
        },
      ),
    );
  }
}
