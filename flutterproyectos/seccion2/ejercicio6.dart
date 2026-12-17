// Ejercicio 6. Parámetros nombrados

void mostrarAlumno({
  required String nombre,
  required String curso,
  int edad = 18,
}) {
  print('Alumno: $nombre | Curso: $curso | Edad: $edad años');
}

void main() {
  mostrarAlumno(
    nombre: 'Ana',
    curso: '2º DAM',
  );

  mostrarAlumno(
    nombre: 'Luis',
    curso: '2º DAM',
    edad: 22,
  );
}
