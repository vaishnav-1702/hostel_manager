import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
         backgroundColor: Colors.amber[800],
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          'View Notifications Here',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
