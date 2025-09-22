import 'package:flutter/material.dart';
import 'package:todo_app/pages/todo_homepage.dart';

void main() {
  runApp(const TodoWorkshopApp());
}

class TodoWorkshopApp extends StatelessWidget {
  const TodoWorkshopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To-Do Workshop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: const TodoHomepage(),
    );
  }
}
