import 'package:busapp/models/driver_model.dart';
import 'package:busapp/models/parent_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> addParent(Parent parent) async {
    try {
      await _db.collection('parents').doc(parent.id).set(parent.toMap());
    } catch (e) {
      print('Error al registrar el padre de familia: $e');
    }
  }

  Future<void> addDriver(Driver driver) async {
    try {
      await _db.collection('drivers').doc(driver.id).set(driver.toMap());
    } catch (e) {
      print('Error al registrar el conductor: $e');
    }
  }

  Future<Driver?> getDriver(String driverId) async {
    try {
      DocumentSnapshot doc = await _db.collection('drivers').doc(driverId).get();
      if (doc.exists) {
        return Driver.fromMap(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      print('Error al obtener datos del conductor: $e');
      return null;
    }
  }

  Future<Parent?> getParent(String parentId) async {
    try {
      DocumentSnapshot doc = await _db.collection('parents').doc(parentId).get();
      if (doc.exists) {
        return Parent.fromMap(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      print('Error al obtener datos del padre de familia: $e');
      return null;
    }
  }
}