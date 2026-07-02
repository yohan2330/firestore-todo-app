// lib/main.dart
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/todo_screen.dart'; // TodoList lives here
// If you ran `flutterfire configure`, also:
// import 'firebase_options.dart';

void main() async {
  // Required before any async work runs ahead of runApp()
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase MUST be initialized before any Firestore call happens
  await Firebase.initializeApp(
    // options: DefaultFirebaseOptions.currentPlatform, // uncomment if using firebase_options.dart
  );

  runApp(TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Firestore Todo App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: TodoList(),
    );
  }
}
