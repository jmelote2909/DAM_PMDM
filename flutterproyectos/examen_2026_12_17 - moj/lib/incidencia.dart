class Incidencia {
  String titulo;
  String ubicacion;
  String prioridad;
  bool resuelta;

  Incidencia({
    required this.titulo,
    required this.ubicacion,
    required this.prioridad,
    this.resuelta = false,
  });
}