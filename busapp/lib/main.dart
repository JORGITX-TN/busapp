import 'package:busapp/screens/login.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Asegura la inicialización de widgets.
  
  try {
    // Inicializa Firebase
    await Firebase.initializeApp(options: FirebaseOptions(apiKey: "AIzaSyDujy7uyTDyV4eNMsfWoht7Hgxp2EYdKRA", appId: "1:474882995473:android:a6ee003de450de7f62c8b0", messagingSenderId: "474882995473", projectId: "donbosco-transporte-escolar"
));
    print('Firebase inicializado correctamente');
  } catch (e) {
    // Imprime el error en la consola para diagnosticar problemas
    print('Error al inicializar Firebase: $e');
  }
  
  // Ejecuta la aplicación después de la inicialización
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) { 
    
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bus App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: LoginScreen(), // Define la pantalla inicial como LoginScreen.
    );
  }
}
