import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/student.dart';

class StudentService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<List<Student>> getStudents() {
    return _db.collection('students').snapshots().map((snapshot) {
      return snapshot.docs.map((document) {
        return Student.fromFirestore(document);
      }).toList();
    });
  }

  Future<void> addStudent(Student student) async {
    await _db.collection('students').doc(student.id).set({
      ...student.toMap(),
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateStudent(Student student) async {
    await _db.collection('students').doc(student.id).update({
      ...student.toMap(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> deleteStudent(String studentId) async {
    await _db.collection('students').doc(studentId).delete();
  }
}