// Ejercicio 7. Procesar una lista mediante un callback

void procesarCadenas(List<String> lista, int Function(String) callback) {
  for (var elemento in lista) {
    final resultado = callback(elemento);
    print('$elemento -> $resultado');
  }
}

int contarVocales(String cadena) {
  const vocales = 'aeiouáéíóúAEIOUÁÉÍÓÚ';
  int contador = 0;
  for (int i = 0; i < cadena.length; i++) {
    if (vocales.contains(cadena[i])) {
      contador++;
    }
  }
  return contador;
}

void main() {
  List<String> palabras = [
    'Flutter',
    'Dart',
    'Android',
    'Aplicacion',
  ];

  print('--- Contar vocales ---');
  procesarCadenas(palabras, contarVocales);

  print('\n--- Longitud de cada cadena ---');
  procesarCadenas(palabras, (cadena) => cadena.length);
}
