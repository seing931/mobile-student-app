import 'package:student_app/controllers/student_controller.dart';
import 'package:student_app/models/student.dart';
import 'package:student_app/services/student_services.dart';
import 'package:student_app/view/pages/add_student_page.dart';
import 'package:student_app/view/widgets/student_card.dart';
import 'package:student_app/view/widgets/student_edit_dialog.dart';
import 'package:flutter/material.dart';

class StudentPage extends StatefulWidget {
  const StudentPage({super.key});

  @override
  State<StudentPage> createState() => _StudentPageState();
}

class _StudentPageState extends State<StudentPage> {
  late final StudentController controller;
  late final VoidCallback controllerListener;

  @override
  void initState() {
    super.initState();

    controller = StudentController(service: StudentService());

    controllerListener = () {
      if (mounted) {
        setState(() {});
      }
    };

    controller.addListener(controllerListener);
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> openAddStudentPage() async {
    final added = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (context) => const AddStudentPage()),
    );

    if (!mounted) return;

    if (added == true) {
      showMessage('Student berjaya ditambah.');
    }
  }

  Future<void> editStudent(Student student) async {
    final updated = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return StudentEditDialog(
          student: student,
          onUpdate: controller.updateStudent,
        );
      },
    );

    if (!mounted) return;

    if (updated == true) {
      showMessage('Data student berjaya dikemas kini.');
    }
  }

  Future<void> deleteStudent(Student student) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Padam Student'),
          content: Text('Adakah anda pasti mahu memadam ${student.name}?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Padam'),
            ),
          ],
        );
      },
    );

    if (confirm != true) return;

    final result = await controller.deleteStudent(student.id);

    if (!mounted) return;

    if (result == null) {
      showMessage('Student berjaya dipadam.');
    } else {
      showMessage(result);
    }
  }

  @override
  void dispose() {
    controller.removeListener(controllerListener);
    controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const SizedBox(height: 12),
            StreamBuilder<List<Student>>(
              stream: controller.students,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const Center(child: Text('Ralat membaca data.'));
                }

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                final students = snapshot.data ?? [];

                if (students.isEmpty) {
                  return const Card(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Icon(Icons.people_outline, size: 60),
                          SizedBox(height: 10),
                          Text('Belum ada student.'),
                        ],
                      ),
                    ),
                  );
                }

                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: students.length,
                  separatorBuilder: (context, index) {
                    return const SizedBox(height: 10);
                  },
                  itemBuilder: (context, index) {
                    final student = students[index];

                    return StudentCard(
                      student: student,
                      onEdit: () {
                        editStudent(student);
                      },
                      onDelete: () {
                        deleteStudent(student);
                      },
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: openAddStudentPage,
        child: const Icon(Icons.add),
      ),
    );
  }
}