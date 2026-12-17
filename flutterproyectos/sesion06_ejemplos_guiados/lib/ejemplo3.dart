import 'package:flutter/material.dart';

void main() {
  runApp(const Ejemplo3App());
}

class Ejemplo3App extends StatelessWidget {
  const Ejemplo3App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ejemplo 3 - Presupuesto de viaje',
      home: ViajeScreen(),
    );
  }
}

class ViajeScreen extends StatefulWidget {
  const ViajeScreen({super.key});

  @override
  State<ViajeScreen> createState() => _ViajeScreenState();
}

class _ViajeScreenState extends State<ViajeScreen> {
  final TextEditingController destinoController = TextEditingController();

  String alojamiento = 'Hotel';
  String transporte = 'Coche';
  double dias = 3;
  bool desayuno = false;
  bool seguro = false;
  double total = 0;
  double progreso = 0;

  @override
  void dispose() {
    destinoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Presupuesto de viaje'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: destinoController,
              decoration: const InputDecoration(
                labelText: 'Destino',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Alojamiento'),
            DropdownButton<String>(
              value: alojamiento,
              isExpanded: true,
              items: const [
                DropdownMenuItem(
                  value: 'Hotel',
                  child: Text('Hotel'),
                ),
                DropdownMenuItem(
                  value: 'Apartamento',
                  child: Text('Apartamento'),
                ),
                DropdownMenuItem(
                  value: 'Camping',
                  child: Text('Camping'),
                ),
              ],
              onChanged: (valor) {
                setState(() {
                  alojamiento = valor!;
                });
              },
            ),
            const SizedBox(height: 16),
            Text('Días: ${dias.round()}'),
            Slider(
              value: dias,
              min: 1,
              max: 14,
              divisions: 13,
              label: dias.round().toString(),
              onChanged: (valor) {
                setState(() {
                  dias = valor;
                });
              },
            ),
            const Text('Transporte'),
            RadioGroup<String>(
              groupValue: transporte,
              onChanged: (valor) {
                setState(() {
                  transporte = valor!;
                });
              },
              child: const Column(
                children: [
                  Row(
                    children: [
                      Radio<String>(value: 'Coche'),
                      Text('Coche'),
                    ],
                  ),
                  Row(
                    children: [
                      Radio<String>(value: 'Tren'),
                      Text('Tren'),
                    ],
                  ),
                  Row(
                    children: [
                      Radio<String>(value: 'Avión'),
                      Text('Avión'),
                    ],
                  ),
                ],
              ),
            ),
            Row(
              children: [
                Checkbox(
                  value: desayuno,
                  onChanged: (valor) {
                    setState(() {
                      desayuno = valor!;
                    });
                  },
                ),
                const Text('Añadir desayuno'),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Seguro de viaje'),
                Switch(
                  value: seguro,
                  onChanged: (valor) {
                    setState(() {
                      seguro = valor;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  double precioAlojamiento = 0;
                  double precioTransporte = 0;

                  if (alojamiento == 'Hotel') {
                    precioAlojamiento = 90;
                  } else if (alojamiento == 'Apartamento') {
                    precioAlojamiento = 65;
                  } else {
                    precioAlojamiento = 35;
                  }

                  if (transporte == 'Coche') {
                    precioTransporte = 80;
                  } else if (transporte == 'Tren') {
                    precioTransporte = 120;
                  } else {
                    precioTransporte = 220;
                  }

                  double nuevoTotal =
                      precioAlojamiento * dias + precioTransporte;

                  if (desayuno) {
                    nuevoTotal += 10 * dias;
                  }

                  if (seguro) {
                    nuevoTotal += 40;
                  }

                  setState(() {
                    total = nuevoTotal;
                    progreso = total / 1500;
                    if (progreso > 1) {
                      progreso = 1;
                    }
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Calcular presupuesto'),
              ),
            ),
            const SizedBox(height: 16),
            Text('Destino: ${destinoController.text}'),
            Text(
              'Presupuesto: ${total.toStringAsFixed(2)} €',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(value: progreso),
            const SizedBox(height: 8),
            Text(
              'Porcentaje del presupuesto máximo: '
              '${(progreso * 100).round()} %',
            ),
          ],
        ),
      ),
    );
  }
}
