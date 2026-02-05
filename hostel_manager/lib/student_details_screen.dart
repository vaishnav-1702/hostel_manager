import 'package:flutter/material.dart';

class StudentDetailsScreen extends StatelessWidget {
  const StudentDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // In a real app, you would fetch student data based on ID passed in arguments
    // For now, we'll use dummy data
    // final String studentId = ModalRoute.of(context)?.settings.arguments as String;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Details'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.tealAccent,
              child: Icon(Icons.person, size: 60, color: Colors.teal),
            ),
            const SizedBox(height: 16),
            const Text(
              'John Doe',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Room 101 (2 Share)',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 32),
            _buildInfoCard(
              title: 'Personal Information',
              children: [
                _buildInfoRow(Icons.phone, 'Phone', '+91 98765 43210'),
                _buildInfoRow(Icons.email, 'Email', 'john.doe@example.com'),
                _buildInfoRow(Icons.person_pin, 'Guardian', 'Jane Doe'),
                _buildInfoRow(Icons.phone_android, 'Guardian Phone', '+91 87654 32109'),
              ],
            ),
            const SizedBox(height: 16),
            _buildInfoCard(
              title: 'Financial Information',
              children: [
                _buildInfoRow(Icons.currency_rupee, 'Rent Amount', '₹500'),
                _buildInfoRow(Icons.check_circle_outline, 'Paid Amount', '₹300', valueColor: Colors.green),
                _buildInfoRow(Icons.warning, 'Due Amount', '₹200', valueColor: Colors.red),
                _buildInfoRow(Icons.calendar_today, 'Due Date', '31-10-2023', valueColor: Colors.red),
              ],
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      // TODO: Implement Edit Logic
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Edit Student Not Implemented')),
                      );
                    },
                    icon: const Icon(Icons.edit),
                    label: const Text('Edit Student'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(context, '/add_payment');
                    },
                    icon: const Icon(Icons.payment),
                    label: const Text('Add Payment'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({required String title, required List<Widget> children}) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            const Divider(),
            const SizedBox(height: 8),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey[600]),
          const SizedBox(width: 12),
          Text(
            '$label:',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: valueColor ?? Colors.black87,
              ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}
