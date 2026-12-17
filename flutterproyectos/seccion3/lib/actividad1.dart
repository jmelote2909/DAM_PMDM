import 'package:flutter/material.dart';

void main() {
  runApp(const Actividad1());
}

class Actividad1 extends StatelessWidget {
  const Actividad1({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Actividad 1',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Mi primera app Flutter'),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: const Center(
          child: Text(
            'Bienvenido a Flutter',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
