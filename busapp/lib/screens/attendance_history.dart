import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AttendanceHistoryScreen extends StatelessWidget {
  const AttendanceHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Historial de Asistencia'),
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
        child: FutureBuilder<QuerySnapshot>(
          // Reemplaza 'attendance' con la subcolección real de asistencia de un estudiante
          future: FirebaseFirestore.instance.collection('attendance').where('studentId', isEqualTo: 'studentId123').get(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return const Center(child: Text('No hay registros de asistencia.', style: TextStyle(fontSize: 18, color: Color.fromRGBO(13, 71, 161, 1))));
            }

            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: ListView.builder(
                itemCount: snapshot.data!.docs.length,
                itemBuilder: (context, index) {
                  var record = snapshot.data!.docs[index].data() as Map<String, dynamic>;
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    child: ListTile(
                      title: Text('Fecha: ${record['date']}', style: TextStyle(fontSize: 18, color: Colors.blue.shade900)),
                      subtitle: Text('Hora: ${record['time']}', style: TextStyle(fontSize: 16, color: Colors.blue.shade700)),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
