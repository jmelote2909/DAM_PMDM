import 'package:examen_2026_12_17/incidencia.dart';
import 'package:flutter/material.dart';
import 'incidencias_repository.dart';

class IncidenciasPage extends StatefulWidget {
  const IncidenciasPage({super.key});

  @override
  State<IncidenciasPage> createState() => _IncidenciasPageState();
}

class _IncidenciasPageState extends State<IncidenciasPage> {
  final repositorio = IncidenciasRepository();
  String busqueda = "";

  // Muestra un diálogo para confirmar la eliminación de una incidencia.
  void confirmarEliminacion(Incidencia incidencia) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Eliminar incidencia'),
          //+ Muestra un mensaje preguntando si se desea eliminar la incidencia.
          //+ El mensaje debe incluir el título de la incidencia seleccionada.
          content: Text(
            '¿Deseas eliminar la incidencia: ${incidencia.titulo}?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                //+ Cierra el diálogo sin eliminar la incidencia.
                Navigator.pop(context);
              },
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                //+ Elimina la incidencia utilizando el repositorio,
                //+ actualiza la interfaz y cierra el diálogo.
                setState(() {
                  repositorio.eliminarIncidencia(incidencia);
                  Navigator.pop(context);
                });
              },
              child: const Text('Eliminar'),
            ),
          ],
        );
      },
    );
  }

  // Devuelve el icono correspondiente a cada nivel de prioridad.
  IconData obtenerIconoPrioridad(String prioridad) {
    switch (prioridad) {
      case 'Alta':
        return Icons.signal_cellular_alt;
      case 'Media':
        return Icons.signal_cellular_alt_2_bar;
      default:
        return Icons.signal_cellular_alt_1_bar;
    }
  }

  @override
  Widget build(BuildContext context) {
    final incidencias = repositorio.obtenerIncidencias();

    //+ Calcula el número total de incidencias pendientes,
    //+ independientemente del filtro de búsqueda.
    final pendientes = repositorio.obtenerIncidenciasPendientes();

    //+ Obtén una lista que contenga únicamente las incidencias
    //+ cuyo título o ubicación contengan el texto de búsqueda.
    //+ No se distinguirá entre mayúsculas y minúsculas.
    //+ Si la búsqueda está vacía, se mostrarán todas las incidencias.????
    final consulta = busqueda.toLowerCase();
    final incidenciasFiltradas = incidencias.where((incidencia) {
      return incidencia.titulo.toLowerCase().contains(consulta) ||
          incidencia.ubicacion.toLowerCase().contains(consulta);
    }).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Incidencias'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Row(
              children: [
                const Icon(Icons.warning_amber),
                const SizedBox(width: 6),
                Text(
                  '$pendientes',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'Buscar incidencia',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (valor) {
                setState(() {
                  busqueda = valor;
                });
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: incidenciasFiltradas.length,
                itemBuilder: (context, index) {
                  final incidencia = incidenciasFiltradas[index];

                  return Card(
                    color: Colors.white,
                    child: ListTile(
                      leading: Icon(
                        //+ Muestra el icono correspondiente al estado:
                        //+ Pendiente: Icons.warning_amber.
                        //+ Resuelta: Icons.check_circle_outline.
                        incidencia.resuelta
                            ? Icons.check_circle_outline
                            : Icons.warning_amber,
                        size: 30,
                      ),
                      title: Text(
                        incidencia.titulo,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(incidencia.ubicacion),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(
                              //+ Muestra el icono correspondiente
                              //+ a la prioridad de la incidencia.
                              obtenerIconoPrioridad(incidencia.prioridad),
                              size: 28,
                            ),
                            tooltip: 'Prioridad: ${incidencia.prioridad}',
                            onPressed: () {
                              //+ Cambia la prioridad de la incidencia
                              //+ utilizando el repositorio y actualiza
                              //+ la interfaz.
                              setState(() {
                                repositorio.cambiarPrioridad(incidencia);
                              });
                            },
                          ),
                          PopupMenuButton<String>(
                            onSelected: (opcion) {
                              //+ Si se selecciona "Marcar como pendiente" o
                              //+ "Marcar como resuelta", cambia el estado de la incidencia
                              //+ utilizando el repositorio y actualiza la interfaz.
                              setState(() {
                                if (opcion == 'estado') {
                                  repositorio.cambiarEstado(incidencia);
                                }
                                //+ Si se selecciona "Eliminar",
                                //+ muestra el diálogo de confirmación.
                                else if (opcion == 'eliminar') {
                                  confirmarEliminacion(incidencia);
                                }
                              });
                            },
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                value: 'estado',
                                child: Text(
                                  //+ El texto debe ser:
                                  //+ "Marcar como pendiente" si está resuelta.
                                  //+ "Marcar como resuelta" si está pendiente.
                                  incidencia.resuelta
                                      ? "Marcar como pendiente"
                                      : "Marcar como resuelta",
                                ),
                              ),
                              const PopupMenuItem(
                                value: 'eliminar',
                                child: Text('Eliminar'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
