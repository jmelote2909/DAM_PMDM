import 'incidencia.dart';

class IncidenciasRepository {
  final List<Incidencia> _incidencias = [
    Incidencia(
      titulo: 'Ordenador averiado',
      ubicacion: 'Aula 12',
      prioridad: 'Alta',
    ),
    Incidencia(
      titulo: 'Fallo de conexión',
      ubicacion: 'Biblioteca',
      prioridad: 'Media',
    ),
    Incidencia(
      titulo: 'Monitor sin señal',
      ubicacion: 'Aula 15',
      prioridad: 'Baja',
      resuelta: true,
    ),
    Incidencia(
      titulo: 'Impresora bloqueada',
      ubicacion: 'Secretaría',
      prioridad: 'Media',
    ),
    Incidencia(
      titulo: 'Proyector averiado',
      ubicacion: 'Aula 8',
      prioridad: 'Alta',
    ),
  ];

  List<Incidencia> obtenerIncidencias() {
    return List.of(_incidencias);
  }

  int obtenerIncidenciasPendientes() {
    int incidenciasPendientes = 0;

    for (var incidencia in _incidencias) {
      if (!incidencia.resuelta) {
        incidenciasPendientes++;
      }
    }

    return incidenciasPendientes;
  }

  void agregarIncidencia(Incidencia incidencia) {
    _incidencias.add(incidencia);
  }

  void eliminarIncidencia(Incidencia incidencia) {
    _incidencias.remove(incidencia);
  }

  void cambiarEstado(Incidencia incidencia) {
    //+ Si la incidencia está pendiente, debe pasar a estar resuelta.
    //+ Si está resuelta, debe pasar a estar pendiente.
    incidencia.resuelta = !incidencia.resuelta;
  }

  void cambiarPrioridad(Incidencia incidencia) {
    //+ Cambia la prioridad de la incidencia de forma cíclica:
    //+ Si es Baja, pasa a Media.
    //+ Si es Media, pasa a Alta.
    //+ Si es Alta, pasa a Baja.
    switch (incidencia.prioridad) {
      case 'Baja':
        incidencia.prioridad = 'Media';
        break;
      case 'Media':
        incidencia.prioridad = 'Alta';
        break;
      case 'Alta':
        incidencia.prioridad = 'Baja';
        break;
    }
  }
}
