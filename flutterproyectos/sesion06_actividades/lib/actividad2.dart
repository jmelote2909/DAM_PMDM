import 'package:flutter/material.dart';

void main() {
  runApp(const Actividad2App());
}

class Actividad2App extends StatelessWidget {
  const Actividad2App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Actividad 2 - Inscripción a un torneo',
      home: TorneoScreen(),
    );
  }
}

class TorneoScreen extends StatefulWidget {
  const TorneoScreen({super.key});

  @override
  State<TorneoScreen> createState() => _TorneoScreenState();
}

class _TorneoScreenState extends State<TorneoScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController aliasController = TextEditingController();
  final TextEditingController correoController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool ocultarPassword = true;
  String? categoria;
  String modalidad = 'Individual';
  bool aceptaNormas = false;
  String errorNormas = '';
  String resultado = '';

  @override
  void dispose() {
    aliasController.dispose();
    correoController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void inscribirse() {
    final bool formValido = formKey.currentState!.validate();

    if (!aceptaNormas) {
      setState(() {
        errorNormas = 'Debes aceptar las normas del torneo para continuar.';
        resultado = '';
      });
      return;
    }

    setState(() {
      errorNormas = '';
      if (formValido) {
        resultado =
            'Alias: ${aliasController.text}\nCategoría: $categoria\nModalidad: $modalidad';
      } else {
        resultado = '';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inscripción a un torneo'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        leading: const Icon(Icons.emoji_events),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: aliasController,
                decoration: const InputDecoration(
                  labelText: 'Alias del participante',
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(),
                ),
                validator: (valor) {
                  if (valor == null || valor.trim().length < 3) {
                    return 'El alias debe tener al menos 3 caracteres';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: correoController,
                decoration: const InputDecoration(
                  labelText: 'Correo electrónico',
                  prefixIcon: Icon(Icons.mail_outline),
                  border: OutlineInputBorder(),
                ),
                validator: (valor) {
                  if (valor == null || !valor.contains('@')) {
                    return 'Introduce un correo válido (debe contener @)';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: passwordController,
                obscureText: ocultarPassword,
                decoration: InputDecoration(
                  labelText: 'Contraseña',
                  prefixIcon: const Icon(Icons.lock_outline),
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(
                      ocultarPassword ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        ocultarPassword = !ocultarPassword;
                      });
                    },
                  ),
                ),
                validator: (valor) {
                  if (valor == null || valor.length < 6) {
                    return 'La contraseña debe tener al menos 6 caracteres';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: categoria,
                decoration: const InputDecoration(
                  labelText: 'Categoría',
                  prefixIcon: Icon(Icons.sports_esports_outlined),
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'Principiante',
                    child: Text('Principiante'),
                  ),
                  DropdownMenuItem(
                    value: 'Intermedio',
                    child: Text('Intermedio'),
                  ),
                  DropdownMenuItem(
                    value: 'Avanzado',
                    child: Text('Avanzado'),
                  ),
                ],
                onChanged: (valor) {
                  setState(() {
                    categoria = valor;
                  });
                },
                validator: (valor) {
                  if (valor == null) {
                    return 'Selecciona una categoría';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              const Text(
                'Modalidad',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              RadioGroup<String>(
                groupValue: modalidad,
                onChanged: (valor) {
                  setState(() {
                    modalidad = valor!;
                  });
                },
                child: const Row(
                  children: [
                    Row(
                      children: [
                        Radio<String>(value: 'Individual'),
                        Text('Individual'),
                      ],
                    ),
                    SizedBox(width: 24),
                    Row(
                      children: [
                        Radio<String>(value: 'Equipos'),
                        Text('Equipos'),
                      ],
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Checkbox(
                    value: aceptaNormas,
                    onChanged: (valor) {
                      setState(() {
                        aceptaNormas = valor!;
                        if (aceptaNormas) {
                          errorNormas = '';
                        }
                      });
                    },
                  ),
                  const Expanded(
                    child: Text('Acepto las normas del torneo'),
                  ),
                ],
              ),
              if (errorNormas.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(left: 12, bottom: 8),
                  child: Text(
                    errorNormas,
                    style: const TextStyle(color: Colors.red, fontSize: 13),
                  ),
                ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: inscribirse,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                icon: const Icon(Icons.play_arrow),
                label: const Text('Inscribirse'),
              ),
              const SizedBox(height: 20),
              if (resultado.isNotEmpty)
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.deepPurple.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.assignment_turned_in, color: Colors.deepPurple),
                          SizedBox(width: 8),
                          Text(
                            'Resumen de inscripción',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.deepPurple,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(resultado),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
