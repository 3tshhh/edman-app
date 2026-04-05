import 'package:flutter/material.dart';

class AnnouncementDetailPage extends StatelessWidget {
  final String id;

  const AnnouncementDetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text('AnnouncementDetailPage: $id')),
    );
  }
}