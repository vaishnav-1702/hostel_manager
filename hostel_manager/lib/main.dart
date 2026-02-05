import 'package:flutter/material.dart';
import 'welcome_screen.dart';
import 'login_screen.dart';
import 'dashboard_screen.dart';
import 'signup_screen.dart';
import 'room_screen.dart';
import 'students_list_screen.dart';
import 'payment_screen.dart';
import 'notification_screen.dart';
import 'student_details_screen.dart';
import 'student_dashboard_screen.dart';
import 'add_payment_screen.dart';

void main() {
  runApp(const HostelManagerApp());
}

class HostelManagerApp extends StatelessWidget {
  const HostelManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hostel Manager',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const WelcomeScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/dashboard': (context) => const DashboardScreen(), // Admin Dashboard
        '/student_dashboard': (context) => const StudentDashboardScreen(), // Student Dashboard
        '/rooms': (context) => const RoomScreen(),
        '/students': (context) => const StudentsListScreen(),
        '/payments': (context) => const PaymentScreen(),
        '/notifications': (context) => const NotificationScreen(),
        '/student_details': (context) => const StudentDetailsScreen(),
        '/add_payment': (context) => const AddPaymentScreen(),
      },
    );
  }
}
