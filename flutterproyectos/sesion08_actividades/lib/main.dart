import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Videoteca de juegos',
      home: VideotecaPage(),
    );
  }
}

class Videojuego {
  final String titulo;
  final String plataforma;
  final String genero;

  const Videojuego({
    required this.titulo,
    required this.plataforma,
    required this.genero,
  });
}

class VideotecaPage extends StatefulWidget {
  const VideotecaPage({super.key});

  @override
  State<VideotecaPage> createState() => _VideotecaPageState();
}

class _VideotecaPageState extends State<VideotecaPage> {
  final List<Videojuego> videojuegos = [
    const Videojuego(
      titulo: 'Minecraft',
      plataforma: 'PC',
      genero: 'Sandbox',
    ),
    const Videojuego(
      titulo: 'Super Mario Odyssey',
      plataforma: 'Switch',
      genero: 'Plataformas',
    ),
    const Videojuego(
      titulo: 'Astro Bot',
      plataforma: 'PS5',
      genero: 'Plataformas',
    ),
    const Videojuego(
      titulo: 'Hollow Knight',
      plataforma: 'PC',
      genero: 'Aventura',
    ),
    const Videojuego(
      titulo: 'Stardew Valley',
      plataforma: 'Switch',
      genero: 'Simulación',
    ),
    const Videojuego(
      titulo: 'Portal 2',
      plataforma: 'PC',
      genero: 'Puzles',
    ),
    const Videojuego(
      titulo: 'Hades',
      plataforma: 'Switch',
      genero: 'Acción',
    ),
    const Videojuego(
      titulo: 'Gran Turismo 7',
      plataforma: 'PS5',
      genero: 'Conducción',
    ),
  ];

  final TextEditingController busquedaController = TextEditingController();
  final TextEditingController tituloController = TextEditingController();
  final TextEditingController plataformaController = TextEditingController();
  final TextEditingController generoController = TextEditingController();

  String textoBusqueda = '';
  String mensajeSeleccion = 'Selecciona un videojuego';

  @override
  void dispose() {
    busquedaController.dispose();
    tituloController.dispose();
    plataformaController.dispose();
    generoController.dispose();
    super.dispose();
  }

  List<Videojuego> obtenerFiltrados() {
    if (textoBusqueda.trim().isEmpty) {
      return videojuegos;
    }
    final String consulta = textoBusqueda.toLowerCase();
    return videojuegos.where((juego) {
      return juego.titulo.toLowerCase().contains(consulta) ||
          juego.plataforma.toLowerCase().contains(consulta);
    }).toList();
  }

  void mostrarDetalle(Videojuego juego) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(juego.titulo),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Plataforma: ${juego.plataforma}'),
              const SizedBox(height: 6),
              Text('Género: ${juego.genero}'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cerrar'),
            ),
          ],
        );
      },
    );
  }

  void abrirDialogoVideojuego({Videojuego? juegoEditar}) {
    final bool esEdicion = juegoEditar != null;
    tituloController.text = esEdicion ? juegoEditar.titulo : '';
    plataformaController.text = esEdicion ? juegoEditar.plataforma : '';
    generoController.text = esEdicion ? juegoEditar.genero : '';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(esEdicion ? 'Editar videojuego' : 'Añadir videojuego'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: tituloController,
                  decoration: const InputDecoration(labelText: 'Título'),
                ),
                TextField(
                  controller: plataformaController,
                  decoration: const InputDecoration(labelText: 'Plataforma'),
                ),
                TextField(
                  controller: generoController,
                  decoration: const InputDecoration(labelText: 'Género'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                final String nuevoTitulo = tituloController.text.trim();
                if (nuevoTitulo.isEmpty) {
                  return;
                }
                final Videojuego nuevoJuego = Videojuego(
                  titulo: nuevoTitulo,
                  plataforma: plataformaController.text.trim(),
                  genero: generoController.text.trim(),
                );

                setState(() {
                  if (esEdicion) {
                    final int indiceOriginal = videojuegos.indexOf(juegoEditar);
                    if (indiceOriginal != -1) {
                      videojuegos[indiceOriginal] = nuevoJuego;
                    }
                  } else {
                    videojuegos.add(nuevoJuego);
                  }
                });
                Navigator.pop(dialogContext);
              },
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
  }

  void confirmarEliminar(Videojuego juego) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Eliminar videojuego'),
          content: Text('¿Quieres eliminar "${juego.titulo}"?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  videojuegos.remove(juego);
                });
                Navigator.pop(dialogContext);
              },
              child: const Text('Eliminar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Videojuego> listaFiltrada = obtenerFiltrados();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Videoteca de juegos'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: busquedaController,
              decoration: InputDecoration(
                hintText: 'Buscar',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
              onChanged: (valor) {
                setState(() {
                  textoBusqueda = valor;
                });
              },
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => abrirDialogoVideojuego(),
              child: const Text('Añadir videojuego'),
            ),
            const SizedBox(height: 12),
            Text(
              mensajeSeleccion,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: listaFiltrada.length,
                itemBuilder: (context, index) {
                  final Videojuego juego = listaFiltrada[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ListTile(
                          leading: const Icon(Icons.sports_esports),
                          title: Text(
                            juego.titulo,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(juego.plataforma),
                          trailing: PopupMenuButton<String>(
                            onSelected: (opcion) {
                              if (opcion == 'editar') {
                                abrirDialogoVideojuego(juegoEditar: juego);
                              } else if (opcion == 'eliminar') {
                                confirmarEliminar(juego);
                              }
                            },
                            itemBuilder: (context) => const [
                              PopupMenuItem(
                                value: 'editar',
                                child: Text('Editar'),
                              ),
                              PopupMenuItem(
                                value: 'eliminar',
                                child: Text('Eliminar'),
                              ),
                            ],
                          ),
                          onTap: () {
                            setState(() {
                              mensajeSeleccion =
                                  'Seleccionado: ${juego.titulo}';
                            });
                          },
                          onLongPress: () {
                            mostrarDetalle(juego);
                          },
                        ),
                        const Divider(height: 1),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: Chip(
                            label: Text(juego.genero),
                          ),
                        ),
                      ],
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
