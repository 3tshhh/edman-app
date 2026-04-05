import 'package:flutter/material.dart';

class TaskDetailPage extends StatelessWidget {
  final String id;

  const TaskDetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text('TaskDetailPage: $id')),
    );
  }
}