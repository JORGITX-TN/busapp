import 'package:cloud_firestore/cloud_firestore.dart';

class Attendance {
  final String studentId;
  final Timestamp date;  // Cambiado a Timestamp

  Attendance({
    required this.studentId,
    required this.date,  // Cambiado a Timestamp
  });

  Map<String, dynamic> toMap() {
    return {
      'studentId': studentId,
      'date': date,  // Guardamos el Timestamp en el campo 'date'
    };
  }

  factory Attendance.fromMap(Map<String, dynamic> map) {
    return Attendance(
      studentId: map['studentId'],
      date: map['date'],  // Asegúrate de obtener el campo Timestamp
    );
  }
}
