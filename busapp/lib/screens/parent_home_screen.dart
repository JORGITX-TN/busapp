import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'add_child.dart';
import 'attendance_history.dart';

class ParentHomeScreen extends StatelessWidget {
  const ParentHomeScreen({super.key});

  Future<List<Map<String, dynamic>>> _fetchChildren(String parentId) async {
    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection('students')
        .where('parentId', isEqualTo: parentId)
        .get();

    return snapshot.docs.map((doc) => doc.data() as Map<String, dynamic>).toList();
  }

  @override
  Widget build(BuildContext context) {
    final String parentId = 'currentParentId'; // Aquí reemplaza con el ID real del usuario padre.

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inicio - Padre'),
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
        child: FutureBuilder<List<Map<String, dynamic>>>(
          future: _fetchChildren(parentId),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return const Center(child: Text('Error al cargar los datos'));
            }
            final children = snapshot.data ?? [];
            
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Text(
                      '¿Qué desea hacer?',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade900,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ...children.map((child) {
                    return Card(
                      child: ListTile(
                        title: Text('${child['firstName']} ${child['lastName']}'),
                        subtitle: Text('Bus: ${child['busCode']}'),
                        trailing: ElevatedButton(
                          onPressed: () {
                            _showDriverDetails(context, child['busCode']);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                            textStyle: const TextStyle(fontSize: 14),
                          ),
                          child: const Text('Consultar Conductor'),
                        ),
                      ),
                    );
                  }).toList(),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const AddChildScreen()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                      textStyle: const TextStyle(fontSize: 18),
                    ),
                    child: const Text('Registrar un Hijo'),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => AttendanceHistoryScreen()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                      textStyle: const TextStyle(fontSize: 18),
                    ),
                    child: const Text('Ver Historial de Asistencia'),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _showDriverDetails(BuildContext context, String busCode) async {
    try {
      final QuerySnapshot driverSnapshot = await FirebaseFirestore.instance
          .collection('drivers')
          .where('busCode', isEqualTo: busCode)
          .get();

      if (driverSnapshot.docs.isNotEmpty) {
        final driverData = driverSnapshot.docs.first.data() as Map<String, dynamic>;

        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: const Text('Datos del Conductor'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Nombre: ${driverData['firstName']} ${driverData['lastName']}'),
                  Text('Ruta: ${driverData['route']}'),
                  Text('Placa del Vehículo: ${driverData['vehiclePlate']}'),
                ],
              ),
              actions: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Cerrar'),
                ),
              ],
            );
          },
        );
      } else {
        _showError(context, 'No se encontró información del conductor.');
      }
    } catch (e) {
      _showError(context, 'Error al obtener los datos del conductor.');
    }
  }

  void _showError(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Error'),
          content: Text(message),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text('Cerrar'),
            ),
          ],
        );
      },
    );
  }
}
