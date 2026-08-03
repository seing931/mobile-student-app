import 'package:student_app/models/student.dart';
import 'package:flutter/material.dart';

class StudentEditDialog extends StatefulWidget {
  final Student student;
  final Future<String?> Function(Student student) onUpdate;

  const StudentEditDialog({
    super.key,
    required this.student,
    required this.onUpdate,
  });

  @override
  State<StudentEditDialog> createState() => _StudentEditDialogState();
}

class _StudentEditDialogState extends State<StudentEditDialog> {
  late final TextEditingController nameController;
  late final TextEditingController phoneController;
  late final TextEditingController courseController;

  bool isUpdating = false;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(text: widget.student.name);

    phoneController = TextEditingController(text: widget.student.phone);

    courseController = TextEditingController(text: widget.student.course);
  }

  Future<void> updateStudent() async {
    final name = nameController.text.trim();
    final phone = phoneController.text.trim();
    final course = courseController.text.trim();

    if (name.isEmpty || phone.isEmpty || course.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sila lengkapkan semua ruangan.')),
      );

      return;
    }

    setState(() {
      isUpdating = true;
    });

    final updatedStudent = Student(
      id: widget.student.id,
      name: name,
      phone: phone,
      course: course,
    );

    final result = await widget.onUpdate(updatedStudent);

    if (!mounted) return;

    setState(() {
      isUpdating = false;
    });

    if (result == null) {
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(result)));
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    courseController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(
        'Edit Student',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              initialValue: widget.student.id,
              enabled: false,
              decoration: const InputDecoration(
                labelText: 'Student ID',
                prefixIcon: Icon(Icons.badge),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: nameController,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Nama',
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Telefon',
                prefixIcon: Icon(Icons.phone),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: courseController,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) {
                if (!isUpdating) {
                  updateStudent();
                }
              },
              decoration: const InputDecoration(
                labelText: 'Kursus',
                prefixIcon: Icon(Icons.menu_book),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: isUpdating
              ? null
              : () {
                  Navigator.pop(context, false);
                },
          child: const Text('Batal'),
        ),
        FilledButton.icon(
          onPressed: isUpdating ? null : updateStudent,
          icon: isUpdating
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.save),
          label: Text(isUpdating ? 'Menyimpan...' : 'Simpan'),
        ),
      ],
    );
  }
}