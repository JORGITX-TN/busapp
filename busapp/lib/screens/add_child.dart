import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddChildScreen extends StatelessWidget {
  const AddChildScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController lastNameController = TextEditingController();
    final TextEditingController gradeController = TextEditingController();
    final TextEditingController levelController = TextEditingController();
    final TextEditingController busCodeController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ingresar Datos del Hijo'),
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
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Image.asset(
                      'assets/images/estudiantes.jpg',
                      height: 150,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: Text(
                      'Registro de Estudiante',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade900,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: nameController,
                    decoration: InputDecoration(
                      labelText: 'Nombre del Hijo',
                      border: OutlineInputBorder(),
                      fillColor: Colors.white70,
                      filled: true,
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: lastNameController,
                    decoration: InputDecoration(
                      labelText: 'Apellido del Hijo',
                      border: OutlineInputBorder(),
                      fillColor: Colors.white70,
                      filled: true,
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: gradeController,
                    decoration: InputDecoration(
                      labelText: 'Curso',
                      border: OutlineInputBorder(),
                      fillColor: Colors.white70,
                      filled: true,
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: levelController,
                    decoration: InputDecoration(
                      labelText: 'Nivel (Primaria/ Secundaria)',
                      border: OutlineInputBorder(),
                      fillColor: Colors.white70,
                      filled: true,
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: busCodeController,
                    decoration: InputDecoration(
                      labelText: 'Código del Bus',
                      border: OutlineInputBorder(),
                      fillColor: Colors.white70,
                      filled: true,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        // Aquí agregamos los datos en la colección 'students' en Firestore
                        FirebaseFirestore.instance.collection('students').add({
                          'firstName': nameController.text,
                          'lastName': lastNameController.text,
                          'grade': gradeController.text,
                          'level': levelController.text,
                          'busCode': busCodeController.text,
                        }).then((value) {
                          // Navegar de vuelta a la pantalla principal
                          Navigator.pop(context);
                        }).catchError((error) {
                          print('Error al agregar al hijo: $error');
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                        textStyle: const TextStyle(fontSize: 18),
                      ),
                      child: const Text('Asociar Hijo con Conductor'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
