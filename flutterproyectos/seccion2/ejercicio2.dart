// Ejercicio 2. Recorrido con for-in

void main() {
  List<String> lenguajes = [
    'Java',
    'Dart',
    'Python',
    'JavaScript',
  ];

  for (var lenguaje in lenguajes) {
    print('Lenguaje: $lenguaje');
  }
}
