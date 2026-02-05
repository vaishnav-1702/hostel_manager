import 'package:flutter/material.dart';
import 'models/user_model.dart'; // Import mock data

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payments'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: mockPayments.isEmpty
          ? const Center(child: Text('No payments found'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: mockPayments.length,
              itemBuilder: (context, index) {
                final payment = mockPayments[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: payment.status == 'Paid'
                          ? Colors.green.withValues(alpha: 0.1)
                          : Colors.red.withValues(alpha: 0.1),
                      child: Icon(
                        payment.status == 'Paid'
                            ? Icons.check_circle
                            : Icons.pending,
                        color: payment.status == 'Paid'
                            ? Colors.green
                            : Colors.red,
                      ),
                    ),
                    title: Text(
                      payment.studentName,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Room: ${payment.roomNumber}'),
                        Text(
                          'Date: ${payment.date}',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '₹${payment.amount.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.purple,
                          ),
                        ),
                        Text(
                          payment.status,
                          style: TextStyle(
                            fontSize: 12,
                            color: payment.status == 'Paid'
                                ? Colors.green
                                : Colors.red,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
