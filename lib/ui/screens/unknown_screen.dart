import 'package:flutter/material.dart';

class UnknownScreen extends StatelessWidget {
  const UnknownScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Unknown screen'),
      ),
      body: const Placeholder(
        child: Text('Screen not found'),
      ),
    );
  }
}
