import 'package:flutter/material.dart';

void main() {
  runApp(App5());
}

class App5 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Producto",
      home: Scaffold(
        appBar: AppBar(
          leading: Icon(Icons.arrow_back, color: Colors.white),
          title: Text("Producto", style: TextStyle(color: Colors.white)),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.favorite, color: Colors.red),
            ),
          ],
          backgroundColor: Colors.blue,
          titleTextStyle: TextStyle(color: Colors.white),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Imagen(),
              TextoPrincipal(),
              Descripcion(),
              Precio(),
              Spacer(),
              BtnAnadir(),
            ],
          ),
        ),
      ),
    );
  }
}

class BtnAnadir extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () {},
      label: Text(
        "Añadir al carrito",
        style: TextStyle(color: Colors.white, fontSize: 20),
      ),
      icon: Icon(Icons.shopping_cart, color: Colors.white, size: 20),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        minimumSize: Size(200, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}

class Precio extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        "3,50€",
        style: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: Colors.green,
        ),
      ),
    );
  }
}

class Descripcion extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Deliciosas galletas caseras con trocitos de chocolate. Crujientes por fuera y suaves por dentro. Perfectas para acompañar un café o un vaso de leche.",
    );
  }
}

class TextoPrincipal extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Galletas de chocolate",
      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    );
  }
}

class Imagen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.network('https://picsum.photos/600/400'),
    );
  }
}

/*
class App4 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "app1",
      home: Scaffold(
        appBar: AppBar(
          title: Text("Tipo de botones", style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.blue,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            //crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {},
                child: Text("Guardar"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  minimumSize: Size(180, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text("Cancelar"),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.blue,
                  minimumSize: Size(180, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              OutlinedButton(
                onPressed: () {},
                child: Text("Editar"),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.blue,
                  minimumSize: Size(180, 50),
                  side: BorderSide(color: Colors.blue, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.delete, color: Colors.red, size: 32),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
*/

/*
class App3 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "app1",
      home: Scaffold(
        appBar: AppBar(
          title: Text("Mi primera app flutter", style: TextStyle(color: Colors.white),),
          backgroundColor: Colors.blue,
        ),
        body: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Image.network('https://picsum.photos/600/400',),
        )
      ),
    );
  }
}
*/

/*
class App2 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "App2",
      home: Scaffold(
        appBar: AppBar(
          title: Text("mi primera app flutter"),
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
          backgroundColor: Colors.blue,
          leading: Icon(Icons.home, size: 40, color: Colors.white),
          actions: [
            Icon(Icons.info, size: 40, color: Colors.white),
            Icon(Icons.settings, size: 40, color: Colors.white),
          ],
        ),
        body: Center(
          child: Text(
            "bienvenido a mi aplicacion",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
          ),
        ),
      ),
    );
  }
}
*/

/*
class App1 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "app1",
      home: Scaffold(
        appBar: AppBar(
          title: Text("Mi primera app flutter"),
          backgroundColor: Colors.blue,
        ),
        body: Center(
          child: Text(
            "bienvenido a flutter",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
          ),
        ),
      ),
    );
  }
}
*/
