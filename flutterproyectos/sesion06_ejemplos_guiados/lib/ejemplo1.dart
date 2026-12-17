import 'package:flutter/material.dart';

void main() {
  runApp(const Ejemplo1App());
}

class Ejemplo1App extends StatelessWidget {
  const Ejemplo1App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ejemplo 1 - Preferencias',
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.deepPurple,
          title: const Text('Configuración'),
          foregroundColor: Colors.white,
          centerTitle: true,
          leading: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        body: const SingleChildScrollView(
          padding: EdgeInsets.all(16.0),
          child: PreferenciasScreen(),
        ),
      ),
    );
  }
}

class PreferenciasScreen extends StatefulWidget {
  const PreferenciasScreen({super.key});

  @override
  State<PreferenciasScreen> createState() => _PreferenciasScreenState();
}

class _PreferenciasScreenState extends State<PreferenciasScreen> {
  bool notificaciones = true;
  bool recibirNovedades = false;
  double tamanoTexto = 18;
  String tema = 'Claro';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Notificaciones'),
            Switch(
              value: notificaciones,
              onChanged: (valor) {
                setState(() {
                  notificaciones = valor;
                });
              },
            ),
          ],
        ),
        Row(
          children: [
            Checkbox(
              value: recibirNovedades,
              onChanged: (valor) {
                setState(() {
                  recibirNovedades = valor!;
                });
              },
            ),
            const Text('Recibir novedades'),
          ],
        ),
        const SizedBox(height: 16),
        Text('Tamaño: ${tamanoTexto.round()}'),
        Slider(
          value: tamanoTexto,
          min: 14,
          max: 30,
          divisions: 8,
          label: tamanoTexto.round().toString(),
          onChanged: (valor) {
            setState(() {
              tamanoTexto = valor;
            });
          },
        ),
        Text(
          'Texto de ejemplo',
          style: TextStyle(fontSize: tamanoTexto),
        ),
        const SizedBox(height: 20),
        const Text('Tema de la aplicación'),
        RadioGroup<String>(
          groupValue: tema,
          onChanged: (valor) {
            setState(() {
              tema = valor!;
            });
          },
          child: const Column(
            children: [
              Row(
                children: [
                  Radio<String>(value: 'Claro'),
                  Text('Claro'),
                ],
              ),
              Row(
                children: [
                  Radio<String>(value: 'Oscuro'),
                  Text('Oscuro'),
                ],
              ),
              Row(
                children: [
                  Radio<String>(value: 'Sistema'),
                  Text('Sistema'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.deepPurple.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Configuración actual',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 6),
              Text('Notificaciones: ${notificaciones ? "activadas" : "desactivadas"}'),
              Text('Recibir novedades: ${recibirNovedades ? "sí" : "no"}'),
              Text('Tamaño del texto: ${tamanoTexto.round()}'),
              Text('Tema: $tema'),
            ],
          ),
        ),
      ],
    );
  }
}
