import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meu Primeiro App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 40, 95, 35),
        ),
      ),
      home: Scaffold(
        body: Center(
          child: Container(
            alignment: Alignment.center,
            width: 460,
            height: 450,
            padding: EdgeInsets.all(20), // Valores muito mais reais
            margin: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Color (0xFFA75F2C),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Color.fromARGB(255, 30, 36, 37),
                  blurRadius: 15,
                  spreadRadius: 2,
                  offset: Offset(0, 8), 
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              textDirection: TextDirection.rtl,
              children: [
                Image(
                  image: NetworkImage(
                    'https://admin.cnnbrasil.com.br/wp-content/uploads/sites/12/2025/05/gato-laranja-e1748043537291.jpg?w=419&h=283&crop=0',
                  ),
                ),
                Text(
                  "Dra. Luciana Rodrigues de Lara",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontFamily: "Arial",
                    wordSpacing: 10,
                    fontSize: 32,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.pets, color: Color.fromARGB(255, 182, 11, 105)),
                    Text(
                      "Médica Veterinária",
                      style: TextStyle(
                        color: Color.fromARGB(255, 182, 11, 105),
                        fontStyle: FontStyle.italic,
                        fontSize: 19,
                        letterSpacing: 5,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.email, color: Color.fromARGB(255, 182, 11, 105)),
                    Text("Email: luciana.rodrigues@example.com"),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.phone, color: Color.fromARGB(255, 182, 11, 105)),
                    Text("Telefone: (11) 98765-4321"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
