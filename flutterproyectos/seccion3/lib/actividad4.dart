import 'package:flutter/material.dart';

void main() {
  runApp(const Actividad4());
}

class Actividad4 extends StatelessWidget {
  const Actividad4({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Actividad 4',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Tipos de botones'),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 200,
                child: ElevatedButton(
                  onPressed: () {
                    // ignore: avoid_print
                    print('Guardar pulsado');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text('Guardar'),
                ),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  // ignore: avoid_print
                  print('Cancelar pulsado');
                },
                child: const Text(
                  'Cancelar',
                  style: TextStyle(color: Colors.blue, fontSize: 16),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: 200,
                child: OutlinedButton(
                  onPressed: () {
                    // ignore: avoid_print
                    print('Editar pulsado');
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.blue,
                    side: const BorderSide(color: Colors.blue),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text('Editar'),
                ),
              ),
              const SizedBox(height: 16),
              CircleAvatar(
                radius: 28,
                backgroundColor: Colors.grey.shade200,
                child: IconButton(
                  onPressed: () {
                    // ignore: avoid_print
                    print('Eliminar pulsado');
                  },
                  icon: const Icon(Icons.delete, color: Colors.red, size: 28),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
