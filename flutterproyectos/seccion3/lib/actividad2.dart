import 'package:flutter/material.dart';

void main() {
  runApp(const Actividad2());
}

class Actividad2 extends StatelessWidget {
  const Actividad2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Actividad 2',
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          centerTitle: true,
          leading: const Icon(Icons.home),
          title: const Text('Mi primera app'),
          actions: [
            IconButton(
              onPressed: () {
                // ignore: avoid_print
                print('Botón de información pulsado');
              },
              icon: const Icon(Icons.info),
            ),
            IconButton(
              onPressed: () {
                // ignore: avoid_print
                print('Botón de configuración pulsado');
              },
              icon: const Icon(Icons.settings),
            ),
          ],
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
