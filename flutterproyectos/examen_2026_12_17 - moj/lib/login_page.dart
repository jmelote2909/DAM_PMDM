import 'package:flutter/material.dart';
import 'incidencias_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final usuarioController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  //+ Declara una variable de estado para controlar la visibilidad
  //+ de la contraseña. Inicialmente estará oculta.
  bool pinVisible = false;

  // Método que se ejecuta cuando se pulsa el botón "Acceder".
  void iniciarSesion() {
    if (formKey.currentState!.validate()) {
      //+ Comprueba las credenciales: usuario "admin" y contraseña "1234".
      //+ Si son correctas, abre la pantalla IncidenciasPage.
      //+ En caso contrario, muestra un diálogo de error.
      if (passwordController.text == "1234" &&
          usuarioController.text == "admin") {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const IncidenciasPage()),
        );
      } else {
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: const Text('Error'),
              content: const Text('Credenciales incorrectas.'),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('Aceptar'),
                ),
              ],
            );
          },
        );
      }
    }
  }

  @override
  void dispose() {
    usuarioController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        //+ Coloca el icono Icons.bug_report_outlined con tamaño 40.
        leading: Icon(Icons.bug_report_outlined, size: 40),
        title: const Text('Gestión de incidencias'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.lock_outline, size: 80),
                const SizedBox(height: 20),
                const Text(
                  'Iniciar sesión',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 30),
                TextFormField(
                  controller: usuarioController,
                  decoration: const InputDecoration(
                    labelText: 'Usuario',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                  //+ Valida que el usuario no esté vacío.
                  validator: (valor) {
                    if (valor == null || valor.isEmpty) {
                      return 'Introduce el nombre de usuario';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: passwordController,
                  //+ Controla la visibilidad de la contraseña.
                  obscureText: !pinVisible,
                  decoration: InputDecoration(
                    labelText: 'Contraseña',
                    prefixIcon: Icon(Icons.lock),
                    border: OutlineInputBorder(),
                    //+ Incorpora un botón a la derecha para mostrar y ocultar
                    //+ la contraseña.
                    //+ Utiliza Icons.visibility e Icons.visibility_off.
                    //+ El icono debe cambiar según el estado de visibilidad.
                    suffixIcon: IconButton(
                      icon: Icon(
                        pinVisible ? Icons.visibility : Icons.visibility_off,
                      ),
                      onPressed: () {
                        setState(() {
                          pinVisible = !pinVisible;
                        });
                      },
                    ),
                  ),
                  //+ Valida que la contraseña no esté vacía.
                  validator: (valor) {
                    if (valor == null || valor.isEmpty) {
                      return 'Introduce la contraseña';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: 180,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    //+ Al pulsar el botón, debe ejecutarse el método iniciarSesion.
                    onPressed: iniciarSesion,
                    child: const Text('Acceder'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
