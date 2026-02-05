import 'package:flutter/material.dart';
import 'models/user_model.dart';
import 'add_payment_screen.dart';

class StudentDashboardScreen extends StatelessWidget {
  const StudentDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Receive User object from arguments
    final user = ModalRoute.of(context)!.settings.arguments as User;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Dashboard'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
             Text(
              'Welcome, ${user.name}!',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            _buildActionCard(
              context,
              title: 'My Profile',
              icon: Icons.person,
              color: Colors.blue,
              onTap: () {
                 Navigator.pushNamed(context, '/student_details');
              },
            ),
            const SizedBox(height: 16),
             _buildRoomCard(context, user.roomDetails), // New Room Card
            const SizedBox(height: 16),
            _buildActionCard(
              context,
              title: 'Pay Fees',
              icon: Icons.payment,
              color: Colors.green,
              onTap: () {
                 Navigator.pushNamed(context, '/add_payment');
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRoomCard(BuildContext context, RoomDetails? room) {
    if (room == null) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Text('No room assigned yet.'),
        ),
      );
    }

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.orange.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                const Icon(Icons.bed, color: Colors.orange, size: 30),
                const SizedBox(width: 12),
                Text(
                  'My Room: ${room.roomNumber}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepOrange,
                  ),
                ),
              ],
            ),
            const Divider(),
            Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                 const Text("Type:", style: TextStyle(fontWeight: FontWeight.w600)),
                 Text(room.type),
               ],
            ),
             const SizedBox(height: 8),
            Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                 const Text("Monthly Fees:", style: TextStyle(fontWeight: FontWeight.w600)),
                 Text('₹${room.fees}'),
               ],
            ),
            const SizedBox(height: 8),
            Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                 const Text("Due Amount:", style: TextStyle(fontWeight: FontWeight.w600)),
                 Text(
                   '₹${room.dueAmount}',
                   style: TextStyle(
                     fontWeight: FontWeight.bold, 
                     color: room.dueAmount > 0 ? Colors.red : Colors.green
                   ),
                 ),
               ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.1),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
