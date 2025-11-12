import 'package:flutter/material.dart';

class StudentSummary extends StatelessWidget {
  final List<Map<String, String>> students;

  const StudentSummary({super.key, required this.students});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Estudiantes'),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          final student = students[index];
          return Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              title: Text('${student['studentName']} ${student['studentLastName']}'),
              subtitle: Text('"Curso: ${student['course']} - ${student['paralelo']}"  "${student['level']}"'),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () {
                  // Aquí implementas la lógica para eliminar el estudiante si es necesario
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

