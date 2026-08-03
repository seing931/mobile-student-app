import 'package:flutter/material.dart';

import '../../models/student.dart';

class StudentCard extends StatelessWidget {
  final Student student;

  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const StudentCard({
    super.key,
    required this.student,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          child: Text(
            student.name.isNotEmpty ? student.name[0].toUpperCase() : "?",
          ),
        ),

        title: Text(
          student.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),

        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(
            "ID : ${student.id}\n"
            "Telefon : ${student.phone}\n"
            "Kursus : ${student.course}",
          ),
        ),

        isThreeLine: true,

        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            if (value == "edit") {
              onEdit();
            }

            if (value == "delete") {
              onDelete();
            }
          },
          itemBuilder: (context) => const [
            PopupMenuItem(
              value: "edit",
              child: Row(
                children: [Icon(Icons.edit), SizedBox(width: 8), Text("Edit")],
              ),
            ),
            PopupMenuItem(
              value: "delete",
              child: Row(
                children: [
                  Icon(Icons.delete),
                  SizedBox(width: 8),
                  Text("Padam"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}