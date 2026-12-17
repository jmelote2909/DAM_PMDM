import 'package:flutter/material.dart';

void main() {
  runApp(const Actividad3App());
}

class Actividad3App extends StatelessWidget {
  const Actividad3App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Actividad 3 - Presupuesto de impresión 3D',
      home: Impresion3DScreen(),
    );
  }
}

class Impresion3DScreen extends StatefulWidget {
  const Impresion3DScreen({super.key});

  @override
  State<Impresion3DScreen> createState() => _Impresion3DScreenState();
}

class _Impresion3DScreenState extends State<Impresion3DScreen> {
  final TextEditingController piezaController = TextEditingController();

  String material = 'PETG';
  String calidad = 'Alta';
  double unidades = 4;
  bool soportes = true;
  bool urgente = true;

  double total = 0;
  double progreso = 0;
  bool calculado = false;

  @override
  void dispose() {
    piezaController.dispose();
    super.dispose();
  }

  void calcularPresupuesto() {
    double precioPorUnidad = 0;
    if (material == 'PLA') {
      precioPorUnidad = 5;
    } else if (material == 'PETG') {
      precioPorUnidad = 7;
    } else {
      precioPorUnidad = 8;
    }

    // 1. Precio base según material y unidades
    double nuevoTotal = precioPorUnidad * unidades;

    // 2. Soportes: +2 € por unidad
    if (soportes) {
      nuevoTotal += 2 * unidades;
    }

    // 3. Incremento según calidad
    if (calidad == 'Alta') {
      nuevoTotal *= 1.25;
    } else if (calidad == 'Máxima') {
      nuevoTotal *= 1.50;
    }

    // 4. Impresión urgente: +20 % sobre el precio final
    if (urgente) {
      nuevoTotal *= 1.20;
    }

    setState(() {
      total = nuevoTotal;
      progreso = (total / 100).clamp(0.0, 1.0);
      calculado = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final String nombrePieza = piezaController.text.isEmpty
        ? 'Sin nombre'
        : piezaController.text;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Presupuesto de impresión 3D'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        leading: const Icon(Icons.view_in_ar),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: piezaController,
              decoration: const InputDecoration(
                labelText: 'Nombre de la pieza',
                prefixIcon: Icon(Icons.inventory_2_outlined),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Material'),
            DropdownButton<String>(
              value: material,
              isExpanded: true,
              items: const [
                DropdownMenuItem(value: 'PLA', child: Text('PLA (5 €/ud)')),
                DropdownMenuItem(value: 'PETG', child: Text('PETG (7 €/ud)')),
                DropdownMenuItem(value: 'ABS', child: Text('ABS (8 €/ud)')),
              ],
              onChanged: (valor) {
                setState(() {
                  material = valor!;
                });
              },
            ),
            const SizedBox(height: 16),
            const Text(
              'Calidad',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            RadioGroup<String>(
              groupValue: calidad,
              onChanged: (valor) {
                setState(() {
                  calidad = valor!;
                });
              },
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Radio<String>(value: 'Estándar'),
                      Text('Estándar'),
                    ],
                  ),
                  Row(
                    children: [
                      Radio<String>(value: 'Alta'),
                      Text('Alta'),
                    ],
                  ),
                  Row(
                    children: [
                      Radio<String>(value: 'Máxima'),
                      Text('Máxima'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Unidades: ${unidades.round()}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Slider(
              value: unidades,
              min: 1,
              max: 10,
              divisions: 9,
              label: unidades.round().toString(),
              onChanged: (valor) {
                setState(() {
                  unidades = valor;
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
                  value: soportes,
                  onChanged: (valor) {
                    setState(() {
                      soportes = valor!;
                    });
                  },
                ),
                const Text('Añadir soportes (+2 €/ud)'),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Row(
                  children: [
                    Icon(Icons.bolt),
                    SizedBox(width: 8),
                    Text('Urgente (+20 %)'),
                  ],
                ),
                Switch(
                  value: urgente,
                  onChanged: (valor) {
                    setState(() {
                      urgente = valor;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: calcularPresupuesto,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                icon: const Icon(Icons.calculate_outlined),
                label: const Text('Calcular presupuesto'),
              ),
            ),
            const SizedBox(height: 16),
            if (calculado)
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
                        Icon(Icons.receipt_long, color: Colors.deepPurple),
                        SizedBox(width: 8),
                        Text(
                          'Resultado del presupuesto',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text('Pieza: $nombrePieza'),
                    Text('Material: $material'),
                    Text('Calidad: $calidad'),
                    Text('Unidades: ${unidades.round()}'),
                    Text('Soportes: ${soportes ? "Sí" : "No"}'),
                    Text('Urgente: ${urgente ? "Sí" : "No"}'),
                    const SizedBox(height: 8),
                    Text(
                      'Total: ${total.toStringAsFixed(2)} €',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(value: progreso),
                    const SizedBox(height: 6),
                    Text(
                      '${(progreso * 100).round()} % del presupuesto máximo (100 €)',
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
