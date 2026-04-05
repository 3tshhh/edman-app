import 'package:flutter/material.dart';

class RulesPage extends StatelessWidget {
  final bool requireConfirm;

  const RulesPage({super.key, this.requireConfirm = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text('RulesPage (requireConfirm: $requireConfirm)')),
    );
  }
}