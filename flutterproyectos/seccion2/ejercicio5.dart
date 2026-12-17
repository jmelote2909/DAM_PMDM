// Ejercicio 5. Parámetros opcionales

void saludar(String nombre, [String saludo = 'Hola']) {
  print('$saludo $nombre');
}

void main() {
  saludar('Ana');
  saludar('Pedro', 'Buenos días');
}
