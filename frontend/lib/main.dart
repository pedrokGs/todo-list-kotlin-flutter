import 'package:flutter/material.dart';
import 'package:frontend/providers/task_provider.dart';
import 'package:frontend/screens/home_screen.dart';
import 'package:frontend/services/task_service.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (context) => TaskProvider(TaskService()),
    child: const MainApp(),),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: "/",
      routes: {
        "/": (context) => const HomeScreen(),
      },
    );
  }
}
