// Ejercicio 4. Funciones y sintaxis =>

int calcularDoble(int numero) => numero * 2;

void mostrarResultado(int numero) {
  print('El doble de $numero es ${calcularDoble(numero)}');
}

void main() {
  mostrarResultado(7);
  mostrarResultado(12);
  mostrarResultado(0);
}
