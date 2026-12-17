import 'package:flutter/material.dart';

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CantidadScreen(),
    );
  }
}

class CantidadScreen extends StatelessWidget {
  const CantidadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF0056C6),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Contador simple',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: const Center(
        child: SelectorCantidad(),
      ),
    );
  }
}

class SelectorCantidad extends StatefulWidget {
  const SelectorCantidad({super.key});

  @override
  State<SelectorCantidad> createState() => _SelectorCantidadState();
}

class _SelectorCantidadState extends State<SelectorCantidad> {
  int cantidad = 1;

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
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Botón decrementar (-)
        Container(
          width: 75,
          height: 75,
          decoration: BoxDecoration(
            color: const Color(0xFFE2E7ED),
            borderRadius: BorderRadius.circular(22),
          ),
          child: IconButton(
            onPressed: decrementar,
            icon: const Icon(
              Icons.remove,
              size: 40,
              color: Colors.black,
            ),
          ),
        ),

        // Número central
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28.0),
          child: Text(
            '$cantidad',
            style: const TextStyle(
              fontSize: 56,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),

        // Botón incrementar (+)
        Container(
          width: 75,
          height: 75,
          decoration: BoxDecoration(
            color: const Color(0xFF0066FF),
            borderRadius: BorderRadius.circular(22),
          ),
          child: IconButton(
            onPressed: incrementar,
            icon: const Icon(
              Icons.add,
              size: 40,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
