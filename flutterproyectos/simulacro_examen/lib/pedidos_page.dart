import 'package:flutter/material.dart';

import 'productos_repository.dart';

class PedidosPage extends StatefulWidget {
  const PedidosPage({super.key});

  @override
  State<PedidosPage> createState() => _PedidosPageState();
}

class _PedidosPageState extends State<PedidosPage> {
  final repositorio = ProductosRepository();
  String busqueda = '';

  void solicitarMaterial(int totalSeleccionados) {
    if (totalSeleccionados == 0) {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Aviso'),
            content: const Text('Debes seleccionar al menos un producto.'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Aceptar'),
              ),
            ],
          );
        },
      );
    } else {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Confirmar solicitud'),
            content: Text(
              '¿Deseas solicitar los $totalSeleccionados productos seleccionados?',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Cancelar'),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    repositorio.limpiarSeleccion();
                  });
                  Navigator.pop(context);
                },
                child: const Text('Confirmar'),
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final productos = repositorio.obtenerProductos();
    final productosFiltrados = productos
        .where(
          (producto) =>
              producto.nombre.toLowerCase().contains(busqueda.toLowerCase()),
        )
        .toList();
    final totalSeleccionados = productos
        .where((producto) => producto.seleccionado)
        .length;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        leading: const Icon(Icons.shopping_cart),
        title: const Text('Pedido de material'),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
        actions: [
          PopupMenuButton<String>(
            onSelected: (opcion) {
              setState(() {
                if (opcion == 'seleccionar') {
                  repositorio.seleccionarTodos();
                } else if (opcion == 'limpiar') {
                  repositorio.limpiarSeleccion();
                }
              });
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'seleccionar',
                child: Text('Seleccionar todos'),
              ),
              PopupMenuItem(
                value: 'limpiar',
                child: Text('Limpiar selección'),
              ),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'Buscar material',
                prefixIcon: Icon(Icons.search, color: Colors.blue.shade800),
                border: const OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),
              onChanged: (valor) {
                setState(() {
                  busqueda = valor;
                });
              },
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: productosFiltrados.length,
                itemBuilder: (context, index) {
                  final producto = productosFiltrados[index];
                  return Card(
                    color: Colors.white,
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      leading: CircleAvatar(
                        radius: 24,
                        backgroundColor: Colors.blue.shade50,
                        child: Icon(
                          Icons.devices,
                          color: Colors.blue.shade800,
                        ),
                      ),
                      title: Text(
                        producto.nombre,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(producto.categoria),
                      trailing: Checkbox(
                        value: producto.seleccionado,
                        activeColor: Colors.blue.shade800,
                        onChanged: (valor) {
                          setState(() {
                            repositorio.cambiarSeleccion(producto, valor!);
                          });
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Productos seleccionados',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '$totalSeleccionados',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade800,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade800,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  solicitarMaterial(totalSeleccionados);
                },
                icon: const Icon(Icons.shopping_cart_checkout),
                label: const Text(
                  'Solicitar material',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
