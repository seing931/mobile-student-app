import 'package:student_app/controllers/student_controller.dart';
import 'package:student_app/services/student_services.dart';
import 'package:student_app/view/widgets/student_form.dart';
import 'package:flutter/material.dart';

class AddStudentPage extends StatefulWidget {
  const AddStudentPage({super.key});

  @override
  State<AddStudentPage> createState() => _AddStudentPageState();
}

class _AddStudentPageState extends State<AddStudentPage> {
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

  Future<void> addStudent() async {
    final result = await controller.addStudent();

    if (!mounted) return;

    if (result == null) {
      Navigator.pop(context, true);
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
      appBar: AppBar(
        title: const Text(
          'Tambah Student',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [StudentForm(controller: controller, onAdd: addStudent)],
        ),
      ),
    );
  }
}