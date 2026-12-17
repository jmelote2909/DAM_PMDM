import 'package:flutter/material.dart';

void main() {
  // Cambia entre App1(), App2() y App3() para probar cada actividad
  runApp(const App3());
}

// ACTIVIDAD 1 — Tarjeta de presentación
class App1 extends StatelessWidget {
  const App1({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "App1",
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Mi presentación", style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.blue,
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(50.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              const CircleAvatar(
                  radius: 100,
                  child: Icon(Icons.person, size: 150),
                ),
              const SizedBox(height: 20),
              const Text(
                "María García",
                style: TextStyle(fontSize: 35.5, fontWeight: FontWeight.bold),
              ),
              const Text("Desarrolladora móvil", style: TextStyle(fontSize: 20)),
              const SizedBox(height: 20),
              const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.mail, size: 40, color: Colors.blue),
                    SizedBox(width: 8),
                    Text("maria@email.com", style: TextStyle(fontSize: 15)),
                  ],
              ),
              const SizedBox(height: 20),
              const Text(
                "Me apasiona crear aplicaciones móviles que mejoren la vida de las personas.",
                style: TextStyle(fontSize: 20),
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // ignore: avoid_print
                    print("Contactar con María García");
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "Contactar",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ACTIVIDAD 2 — Ficha de producto
class App2 extends StatelessWidget {
  const App2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "app2",
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: const Text("Detalle del producto"),
          foregroundColor: Colors.white,
          centerTitle: true,
          leading: const Icon(Icons.arrow_back, color: Colors.white),
          actions: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.favorite_border)),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Center(
            child: Column(
              children: [
                Image.network(
                  "https://images.pexels.com/photos/8473534/pexels-photo-8473534.jpeg",
                  width: 700,
                  height: 300,
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 12),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Zapatillas deportivas",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          color: Color.fromARGB(255, 255, 208, 0),
                        ),
                        Text(
                          "4.5",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Zapatillas cómodas y ligeras para el día a día",
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "59,99€",
                    style: TextStyle(
                      fontSize: 30,
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: const Color.fromARGB(255, 232, 240, 231),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(Icons.local_shipping_outlined, color: Colors.blue),
                      Text("Envío gratis en 24-48 horas"),
                      Icon(Icons.verified_user_outlined, color: Colors.blue),
                      Text("Devolución fácil 30 días"),
                    ],
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    icon: const Icon(
                      Icons.shopping_cart_outlined,
                      color: Colors.white,
                      size: 30,
                    ),
                    label: const Text(
                      "Añadir al carrito",
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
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

// ACTIVIDAD 3 — Ficha de restaurante ("La Terraza")
class App3 extends StatelessWidget {
  const App3({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "App3",
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFFD85C27),
          foregroundColor: Colors.white,
          centerTitle: true,
          leading: const Icon(Icons.arrow_back, color: Colors.white),
          title: const Text(
            "La Terraza",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.phone),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.favorite_border),
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Imagen del restaurante
              Image.network(
                "https://images.pexels.com/photos/262978/pexels-photo-262978.jpeg",
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Nombre del restaurante
                    const Text(
                      "La Terraza",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Fila con valoración, ubicación y precio
                    const Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 20),
                        SizedBox(width: 4),
                        Text(
                          "4.7",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(width: 14),
                        Icon(
                          Icons.location_on,
                          color: Color(0xFFD85C27),
                          size: 20,
                        ),
                        SizedBox(width: 4),
                        Text("Aracena"),
                        SizedBox(width: 14),
                        Text(
                          "|  20-30 € por persona",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Descripción
                    const Text(
                      "Cocina tradicional con productos de la sierra y una amplia terraza exterior.",
                      style: TextStyle(fontSize: 15, color: Colors.black87),
                    ),
                    const SizedBox(height: 16),

                    // Container con 3 acciones: Llamar, Ubicación, Compartir
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF6F2EC),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              Icon(Icons.phone, color: Color(0xFFD85C27)),
                              SizedBox(height: 4),
                              Text("Llamar"),
                            ],
                          ),
                          Column(
                            children: [
                              Icon(Icons.location_on, color: Color(0xFFD85C27)),
                              SizedBox(height: 4),
                              Text("Ubicación"),
                            ],
                          ),
                          Column(
                            children: [
                              Icon(Icons.share, color: Color(0xFFD85C27)),
                              SizedBox(height: 4),
                              Text("Compartir"),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Sección Especialidad del día
                    const Text(
                      "Especialidad del día",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Tarjeta del plato
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF9F9F9),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              "https://images.pexels.com/photos/675951/pexels-photo-675951.jpeg",
                              width: 110,
                              height: 85,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Solomillo ibérico",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  "Con patatas panaderas y salsa al Pedro Ximénez",
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey,
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  "14,50 €",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFFD85C27),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Botón Reservar mesa
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFD85C27),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        icon: const Icon(Icons.calendar_today, size: 20),
                        label: const Text(
                          "Reservar mesa",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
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
