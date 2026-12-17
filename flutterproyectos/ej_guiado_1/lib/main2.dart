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
      home: SelectorCantidad(),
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
  final int precio = 12;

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
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF0066FF),
        elevation: 0,
        title: const Text(
          'Compra de entradas',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: [
          // Píldora superior derecha con la cantidad
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0x40FFFFFF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Cantidad: $cantidad',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Título principal
            const Text(
              'Selecciona cuántas\nentradas quieres',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E293B),
                height: 1.25,
              ),
            ),

            const SizedBox(height: 35),

            // Fila con el selector ( -  número  + )
            Fila(
              cantidad: cantidad,
              incrementar: incrementar,
              decrementar: decrementar,
            ),

            const SizedBox(height: 15),

            // Texto precio por entrada
            Text(
              'Precio por entrada: $precio €',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 30),

            // Tarjeta de Resumen
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF5FD),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Resumen',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Total: ${cantidad * precio} €',
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0052CC),
                    ),
                  ),
                ],
              ),
            ),

            const Spacer(),

            // Botón inferior Continuar
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0066FF),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Continuar',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

// Widget personalizado para la fila del selector
class Fila extends StatelessWidget {
  const Fila({
    super.key,
    required this.cantidad,
    required this.incrementar,
    required this.decrementar,
  });

  final int cantidad;
  final VoidCallback incrementar;
  final VoidCallback decrementar;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Botón menos (-)
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: const Color(0xFFD6E4FF),
            borderRadius: BorderRadius.circular(16),
          ),
          child: IconButton(
            onPressed: decrementar,
            icon: const Icon(
              Icons.remove,
              size: 32,
              color: Color(0xFF0052CC),
            ),
          ),
        ),

        // Número central
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28.0),
          child: Text(
            '$cantidad',
            style: const TextStyle(
              fontSize: 52,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
        ),

        // Botón más (+)
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: const Color(0xFFD6E4FF),
            borderRadius: BorderRadius.circular(16),
          ),
          child: IconButton(
            onPressed: incrementar,
            icon: const Icon(
              Icons.add,
              size: 32,
              color: Color(0xFF0052CC),
            ),
          ),
        ),
      ],
    );
  }
}
