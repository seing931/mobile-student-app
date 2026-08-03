import 'package:student_app/services/student_services.dart';
import 'package:flutter/material.dart';

import '../models/student.dart';

class StudentController extends ChangeNotifier {
  final StudentService service;

  StudentController({required this.service});

  final studentIdController = TextEditingController();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final courseController = TextEditingController();

  bool isSaving = false;

  Stream<List<Student>> get students {
    return service.getStudents();
  }

  Future<String?> addStudent() async {
    final studentId = studentIdController.text.trim();
    final name = nameController.text.trim();
    final phone = phoneController.text.trim();
    final course = courseController.text.trim();

    if (studentId.isEmpty || name.isEmpty || phone.isEmpty || course.isEmpty) {
      return 'Sila lengkapkan semua ruangan.';
    }

    isSaving = true;
    notifyListeners();

    try {
      final student = Student(
        id: studentId,
        name: name,
        phone: phone,
        course: course,
      );

      await service.addStudent(student);

      clearForm();

      return null;
    } catch (error) {
      return 'Gagal menambah student: $error';
    } finally {
      isSaving = false;
      notifyListeners();
    }
  }

  Future<String?> updateStudent(Student student) async {
    if (student.name.trim().isEmpty ||
        student.phone.trim().isEmpty ||
        student.course.trim().isEmpty) {
      return 'Sila lengkapkan semua ruangan.';
    }

    try {
      await service.updateStudent(student);
      return null;
    } catch (error) {
      return 'Gagal mengemas kini student: $error';
    }
  }

  Future<String?> deleteStudent(String studentId) async {
    try {
      await service.deleteStudent(studentId);
      return null;
    } catch (error) {
      return 'Gagal memadam student: $error';
    }
  }

  void clearForm() {
    studentIdController.clear();
    nameController.clear();
    phoneController.clear();
    courseController.clear();
  }

  @override
  void dispose() {
    studentIdController.dispose();
    nameController.dispose();
    phoneController.dispose();
    courseController.dispose();
    super.dispose();
  }
}