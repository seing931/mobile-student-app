import 'package:flutter/material.dart';

import '../../controllers/student_controller.dart';

class StudentForm extends StatelessWidget {
  final StudentController controller;
  final VoidCallback onAdd;

  const StudentForm({super.key, required this.controller, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.school, size: 60, color: Colors.indigo),
            const SizedBox(height: 10),

            const Text(
              "Tambah Student",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: controller.studentIdController,
              decoration: const InputDecoration(
                labelText: "Student ID",
                prefixIcon: Icon(Icons.badge),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: controller.nameController,
              decoration: const InputDecoration(
                labelText: "Nama",
                prefixIcon: Icon(Icons.person),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: controller.phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: "Telefon",
                prefixIcon: Icon(Icons.phone),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: controller.courseController,
              decoration: const InputDecoration(
                labelText: "Kursus",
                prefixIcon: Icon(Icons.menu_book),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              height: 50,
              child: FilledButton.icon(
                onPressed: controller.isSaving ? null : onAdd,
                icon: controller.isSaving
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.add),
                label: Text(
                  controller.isSaving
                      ? "Sedang Menyimpan..."
                      : "Tambah Student",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}