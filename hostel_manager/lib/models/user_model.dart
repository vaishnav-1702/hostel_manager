
enum UserRole { admin, student }

class RoomDetails {
  final String roomNumber;
  final String type; // e.g., "2 Share"
  final double fees;
  final double dueAmount;

  RoomDetails({
    required this.roomNumber,
    required this.type,
    required this.fees,
    required this.dueAmount,
  });
}

class User {
  final String id;
  final String name;
  final String email;
  final String password;
  final UserRole role;
  final RoomDetails? roomDetails; // Only for students

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.role,
    this.roomDetails,
  });
}

class Payment {
  final String id;
  final String studentName;
  final String roomNumber;
  final double amount;
  final String status; // "Paid", "Pending"
  final String date;

  Payment({
    required this.id,
    required this.studentName,
    required this.roomNumber,
    required this.amount,
    required this.status,
    required this.date,
  });
}

// --- Mock Data ---

final List<User> mockUsers = [
  User(
    id: 'u1',
    name: 'Admin User',
    email: 'admin@hostel.com',
    password: 'admin123',
    role: UserRole.admin,
  ),
  User(
    id: 'u2',
    name: 'John Student',
    email: 'student@hostel.com',
    password: 'student123',
    role: UserRole.student,
    roomDetails: RoomDetails(
      roomNumber: '101',
      type: '2 Share Non-AC',
      fees: 5000,
      dueAmount: 2000,
    ),
  ),
  User(
    id: 'u3',
    name: 'Jane Smith',
    email: 'jane@hostel.com',
    password: 'password',
    role: UserRole.student,
    roomDetails: RoomDetails(
      roomNumber: '205',
      type: '4 Share AC',
      fees: 4000,
      dueAmount: 0,
    ),
  ),
];

final List<Payment> mockPayments = [
  Payment(id: 'p1', studentName: 'John Student', roomNumber: '101', amount: 3000, status: 'Paid', date: '2023-10-01'),
  Payment(id: 'p2', studentName: 'John Student', roomNumber: '101', amount: 2000, status: 'Pending', date: '2023-11-01'),
  Payment(id: 'p3', studentName: 'Jane Smith', roomNumber: '205', amount: 4000, status: 'Paid', date: '2023-10-05'),
  Payment(id: 'p4', studentName: 'Mike Ross', roomNumber: '302', amount: 2500, status: 'Paid', date: '2023-09-15'),
  Payment(id: 'p5', studentName: 'Rachel Green', roomNumber: '104', amount: 5000, status: 'Pending', date: '2023-10-20'),
];
