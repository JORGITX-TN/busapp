import 'package:cloud_firestore/cloud_firestore.dart';

class Student {
  final String firstName;
  final String lastName;
  final String grade;
  final String nivel; // Campo agregado
  final DocumentReference parentId;   // Referencia al documento de padres
  final DocumentReference driverId;   // Referencia al documento de conductor
  final List<dynamic> attendance;

  Student({
    required this.firstName,
    required this.lastName,
    required this.grade,
    required this.nivel,  // Campo agregado
    required this.parentId,
    required this.driverId,
    required this.attendance,
  });

  // Convertir el objeto Student a un Map para almacenarlo en Firestore
  Map<String, dynamic> toMap() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'grade': grade,
      'nivel': nivel,  // Campo agregado
      'parentId': parentId,
      'driverId': driverId,
      'attendance': attendance,
    };
  }

  // Crear un objeto Student a partir de un Map
  static Student fromMap(Map<String, dynamic> map) {
    return Student(
      firstName: map['firstName'],
      lastName: map['lastName'],
      grade: map['grade'],
      nivel: map['nivel'],  // Campo agregado
      parentId: map['parentId'],
      driverId: map['driverId'],
      attendance: List<dynamic>.from(map['attendance']),
    );
  }
}
