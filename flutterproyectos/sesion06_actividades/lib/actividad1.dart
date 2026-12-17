import 'package:flutter/material.dart';

void main() {
  runApp(const Actividad1App());
}

class Actividad1App extends StatelessWidget {
  const Actividad1App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Actividad 1 - Configurador de personaje',
      home: PersonajeScreen(),
    );
  }
}

class PersonajeScreen extends StatefulWidget {
  const PersonajeScreen({super.key});

  @override
  State<PersonajeScreen> createState() => _PersonajeScreenState();
}

class _PersonajeScreenState extends State<PersonajeScreen> {
  final TextEditingController nombreController = TextEditingController();

  String clase = 'Explorador';
  String dificultad = 'Normal';
  double nivel = 6;
  bool tutorial = true;
  bool sonido = true;

  @override
  void dispose() {
    nombreController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String nombre = nombreController.text.isEmpty
        ? 'Sin nombre'
        : nombreController.text;
    final String textoTutorial = tutorial ? 'Sí' : 'No';
    final String textoSonido = sonido ? 'Activado' : 'Desactivado';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Configurador de personaje'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        leading: const Icon(Icons.sports_esports),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: nombreController,
              decoration: const InputDecoration(
                labelText: 'Nombre del personaje',
                prefixIcon: Icon(Icons.person_outline),
                border: OutlineInputBorder(),
              ),
              onChanged: (_) {
                setState(() {});
              },
            ),
            const SizedBox(height: 16),
            const Text('Clase'),
            DropdownButton<String>(
              value: clase,
              isExpanded: true,
              items: const [
                DropdownMenuItem(value: 'Guerrero', child: Text('Guerrero')),
                DropdownMenuItem(value: 'Mago', child: Text('Mago')),
                DropdownMenuItem(value: 'Explorador', child: Text('Explorador')),
              ],
              onChanged: (valor) {
                setState(() {
                  clase = valor!;
                });
              },
            ),
            const SizedBox(height: 16),
            const Text('Dificultad'),
            RadioGroup<String>(
              groupValue: dificultad,
              onChanged: (valor) {
                setState(() {
                  dificultad = valor!;
                });
              },
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Radio<String>(value: 'Fácil'),
                      Text('Fácil'),
                    ],
                  ),
                  Row(
                    children: [
                      Radio<String>(value: 'Normal'),
                      Text('Normal'),
                    ],
                  ),
                  Row(
                    children: [
                      Radio<String>(value: 'Difícil'),
                      Text('Difícil'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Nivel inicial: ${nivel.round()}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Slider(
              value: nivel,
              min: 1,
              max: 10,
              divisions: 9,
              label: nivel.round().toString(),
              onChanged: (valor) {
                setState(() {
                  nivel = valor;
                });
              },
            ),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('1'),
                Text('10'),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Checkbox(
                  value: tutorial,
                  onChanged: (valor) {
                    setState(() {
                      tutorial = valor!;
                    });
                  },
                ),
                const Text('Comenzar con tutorial'),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Row(
                  children: [
                    Icon(Icons.volume_up_outlined),
                    SizedBox(width: 8),
                    Text('Sonido'),
                  ],
                ),
                Switch(
                  value: sonido,
                  onChanged: (valor) {
                    setState(() {
                      sonido = valor;
                    });
                  },
                ),
              ],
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
                  const Row(
                    children: [
                      Icon(Icons.assignment_outlined, color: Colors.deepPurple),
                      SizedBox(width: 8),
                      Text(
                        'Configuración del personaje',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text('Personaje: $nombre'),
                  Text('Clase: $clase'),
                  Text('Nivel: ${nivel.round()}'),
                  Text('Dificultad: $dificultad'),
                  Text('Tutorial: $textoTutorial'),
                  Text('Sonido: $textoSonido'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
