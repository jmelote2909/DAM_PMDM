// Ejercicio 3. Null safety

void main() {
  String? correo;

  print(correo ?? 'Correo no disponible');

  correo = 'alumno@centro.es';
  // ignore: dead_code, dead_null_aware_expression
  print(correo ?? 'Correo no disponible');

  // ignore: invalid_null_aware_operator
  print('Longitud del correo: ${correo?.length}');
}
