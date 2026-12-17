// Ejercicio 8. Clase y constructores

class Producto {
  final String nombre;
  final double precio;
  final bool disponible;

  Producto({
    required this.nombre,
    required this.precio,
    this.disponible = true,
  });

  void mostrarDatos() {
    print('Producto: $nombre');
    print('Precio: ${precio.toStringAsFixed(2)} €');
    print('Disponible: $disponible');
  }
}

void main() {
  var producto1 = Producto(
    nombre: 'Teclado',
    precio: 39.95,
  );

  var producto2 = Producto(
    nombre: 'Ratón inalámbrico',
    precio: 24.50,
    disponible: false,
  );

  producto1.mostrarDatos();
  print('---');
  producto2.mostrarDatos();
}
