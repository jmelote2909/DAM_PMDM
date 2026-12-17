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
      home: EntradasScreen(),
    );
  }
}

class EntradasScreen extends StatefulWidget {
  const EntradasScreen({super.key});

  @override
  State<EntradasScreen> createState() => _EntradasScreenState();
}

class _EntradasScreenState extends State<EntradasScreen> {
  int cantidad = 1;
  final double precioEntrada = 12.0;

  void incrementar() {
    setState(() {
      cantidad++;
    });
  }

  void decrementar() {
    if (cantidad > 1) {
      setState(() {
        cantidad--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Entradas'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: CantidadAppBar(cantidad: cantidad),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Icon(Icons.confirmation_num, size: 70, color: Colors.blue),
            const SizedBox(height: 12),
            const Text(
              'Concierto',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '${precioEntrada.toStringAsFixed(2)} € por entrada',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 40),
            const Text(
              'Selecciona la cantidad',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 12),
            SelectorCantidad(
              cantidad: cantidad,
              onIncrementar: incrementar,
              onDecrementar: decrementar,
            ),
            const Spacer(),
            ResumenPrecio(
              cantidad: cantidad,
              precioEntrada: precioEntrada,
            ),
          ],
        ),
      ),
    );
  }
}

class CantidadAppBar extends StatelessWidget {
  final int cantidad;

  const CantidadAppBar({
    super.key,
    required this.cantidad,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      'Cantidad: $cantidad',
      style: const TextStyle(fontSize: 16),
    );
  }
}

class SelectorCantidad extends StatelessWidget {
  final int cantidad;
  final VoidCallback onIncrementar;
  final VoidCallback onDecrementar;

  const SelectorCantidad({
    super.key,
    required this.cantidad,
    required this.onIncrementar,
    required this.onDecrementar,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          onPressed: onDecrementar,
          icon: const Icon(Icons.remove),
        ),
        const SizedBox(width: 20),
        Text(
          '$cantidad',
          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        ),
        const SizedBox(width: 20),
        IconButton(
          onPressed: onIncrementar,
          icon: const Icon(Icons.add),
        ),
      ],
    );
  }
}

class ResumenPrecio extends StatelessWidget {
  final int cantidad;
  final double precioEntrada;

  const ResumenPrecio({
    super.key,
    required this.cantidad,
    required this.precioEntrada,
  });

  @override
  Widget build(BuildContext context) {
    final double total = cantidad * precioEntrada;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Precio total:',
            style: TextStyle(fontSize: 20),
          ),
          Text(
            '${total.toStringAsFixed(2)} €',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
