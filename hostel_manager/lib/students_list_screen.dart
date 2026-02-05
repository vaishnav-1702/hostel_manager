import 'package:flutter/material.dart';

class StudentsListScreen extends StatelessWidget {
  const StudentsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Retrieve arguments passed from navigation
    final String? roomType = ModalRoute.of(context)?.settings.arguments as String?;
    final String title = roomType != null ? '$roomType Students' : 'All Students';

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 10, // Dummy count
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.teal.shade100,
                child: Text('${index + 1}'),
              ),
              title: Text('Student Name ${index + 1}'),
              subtitle: Text(roomType ?? 'Assigned Room: 10${index + 1}'),
              trailing: Chip(
                label: Text(index % 2 == 0 ? 'Paid' : 'Due'),
                backgroundColor: index % 2 == 0 ? Colors.green[100] : Colors.red[100],
                labelStyle: TextStyle(
                  color: index % 2 == 0 ? Colors.green : Colors.red,
                ),
              ),
              onTap: () {
                Navigator.pushNamed(context, '/student_details');
              },
            ),
          );
        },
      ),
    );
  }
}
