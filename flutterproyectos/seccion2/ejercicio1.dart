// Ejercicio 1. Variables e interpolación

void main() {
  var nombre = 'Ana';
  var edad = 20;
  double altura = 1.68;
  bool estudiante = true;

  print('$nombre tiene $edad años, mide $altura m y es estudiante: $estudiante');

  dynamic dato = 'Hola Dart';
  print('Valor de dato (String): $dato');

  dato = 42;
  print('Valor de dato (int): $dato');

  dato = false;
  print('Valor de dato (bool): $dato');
}
