import 'package:flutter/material.dart';
import 'formulario_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TechStore UAI',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const FormularioScreen(),
    );
  }
}
