import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MarkAttendanceScreen extends StatefulWidget {
  const MarkAttendanceScreen({super.key});

  @override
  _MarkAttendanceScreenState createState() => _MarkAttendanceScreenState();
}

class _MarkAttendanceScreenState extends State<MarkAttendanceScreen> {
  List<Map<String, dynamic>> students = [];
  Map<String, bool> attendanceStatus = {};

  @override
  void initState() {
    super.initState();
    _fetchStudents();
  }

  // Función para obtener los estudiantes desde Firestore
  Future<void> _fetchStudents() async {
    try {
      final QuerySnapshot snapshot = await FirebaseFirestore.instance.collection('students').get();
      final studentList = snapshot.docs.map((doc) => doc.data() as Map<String, dynamic>).toList();

      setState(() {
        students = studentList;
        attendanceStatus = {for (var student in students) student['studentId']: false}; // Inicializamos los estados
      });
    } catch (e) {
      print('Error al cargar los estudiantes: $e');
    }
  }

  // Función para registrar la asistencia
  Future<void> _registerAttendance() async {
    try {
      for (var student in students) {
        if (attendanceStatus[student['studentId']] == true) {
          await FirebaseFirestore.instance.collection('attendance').add({
            'studentId': student['studentId'],
            'date': DateTime.now().toString().split(' ')[0], // Fecha actual
            'time': DateTime.now().toString().split(' ')[1], // Hora actual
          });
        }
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Asistencia registrada correctamente')),
      );
    } catch (e) {
      print('Error al registrar la asistencia: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error al registrar la asistencia')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Marcar Asistencia'),
        backgroundColor: Colors.blue, // Color del AppBar
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.yellow, Colors.blue],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              if (students.isEmpty)
                const Center(child: CircularProgressIndicator())
              else
                Expanded(
                  child: ListView.builder(
                    itemCount: students.length,
                    itemBuilder: (context, index) {
                      var student = students[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8.0),
                        child: ListTile(
                          title: Text(
                            '${student['firstName']} ${student['lastName']}',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.blue.shade900,
                            ),
                          ),
                          subtitle: Text(
                            'Curso: ${student['grade']} - Nivel: ${student['level']}',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.blue.shade700,
                            ),
                          ),
                          trailing: Checkbox(
                            value: attendanceStatus[student['studentId']],
                            onChanged: (bool? value) {
                              setState(() {
                                attendanceStatus[student['studentId']] = value ?? false;
                              });
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),
              const SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: _registerAttendance,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                    textStyle: const TextStyle(fontSize: 18),
                  ),
                  child: const Text('Registrar Asistencia'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
