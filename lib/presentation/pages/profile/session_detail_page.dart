import 'package:flutter/material.dart';

class SessionDetailPage extends StatelessWidget {
  final String sessionId;

  const SessionDetailPage({super.key, required this.sessionId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text('SessionDetailPage: $sessionId')),
    );
  }
}