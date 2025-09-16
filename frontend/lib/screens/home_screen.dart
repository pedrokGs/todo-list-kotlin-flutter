import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:frontend/providers/task_provider.dart';
import 'package:frontend/screens/add_task_form_screen.dart';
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
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final taskProvider = Provider.of<TaskProvider>(context, listen: false);
      taskProvider.load();
    });
  }


  @override
  Widget build(BuildContext context) {
    final taskProvider = Provider.of<TaskProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
      ),
      body: taskProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : taskProvider.tasks.isEmpty
          ? const Center(child: Text("Nenhuma task encontrada"))
          : ListView.builder(
        itemCount: taskProvider.tasks.length,
        itemBuilder: (context, index) {
          final task = taskProvider.tasks[index];
          return ListTile(
            title: Text(task.title),
            subtitle: Text("Categoria: ${task.category}"),
            leading: Checkbox(
              value: task.done,
              onChanged: (value) async {
                if (value != null) {
                  await taskProvider
                      .toggleDone(value, task.id.toString());
                }
              },
            ),
            trailing: IconButton(
              onPressed: () async {
                try {
                  await taskProvider.deleteTask(task.id!);
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text("Erro ao deletar task")),
                  );
                }
              },
              icon: const Icon(Icons.delete, color: Colors.red),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => AddTaskForm(),)),child: Icon(Icons.add)),

    );
  }
}
