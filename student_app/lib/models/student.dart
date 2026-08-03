import 'package:cloud_firestore/cloud_firestore.dart';

class Student {
  final String id;
  final String name;
  final String phone;
  final String course;

  const Student({
    required this.id,
    required this.name,
    required this.phone,
    required this.course,
  });

  factory Student.fromFirestore(DocumentSnapshot document) {
    final data = document.data() as Map<String, dynamic>;

    return Student(
      id: document.id,
      name: data['name'] ?? '-',
      phone: data['phone'] ?? '-',
      course: data['course'] ?? '-',
    );
  }

  Map<String, dynamic> toMap() {
    return {'name': name, 'phone': phone, 'course': course};
  }
}