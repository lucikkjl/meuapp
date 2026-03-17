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
          seedColor: const Color.fromARGB(255, 255, 232, 201),
        ),
      ),
      home: Scaffold(
        body: Center(
          child: Container(
            alignment: Alignment.center,
            width: 550,
            height: 400,
            padding: EdgeInsets.all(20), // Valores muito mais reais
            margin: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 209, 160, 125),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Color.fromARGB(255, 182, 182, 182),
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
                Padding(
                  padding: EdgeInsets.only(bottom: 20),
                  child: CircleAvatar(
                    radius: 75,
                    backgroundImage: NetworkImage(
                      'https://encrypted-tbn1.gstatic.com/images?q=tbn:ANd9GcTq9tcyomyIpJ6UBuoqN5as5FTtsm2JkcyOvkgeizs-4LNEGQEu',
                    ),
                  ),
                ),
                Text(
                  "Dra. Luciana Rodrigues de Lara",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontFamily: "Arial",
                    wordSpacing: 10,
                    fontSize: 28,
                    color: Color.fromARGB(255, 255, 247, 239),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.pets, color: Color.fromARGB(255, 255, 255, 255)),
                    Text(
                      "Médica Veterinária",
                      style: TextStyle(
                        color: Color.fromARGB(255, 255, 255, 255),
                        fontStyle: FontStyle.italic,
                        fontSize: 21,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.email, color: Color.fromARGB(255, 255, 255, 255)),
                    Text("Email: luciana.rodrigues@example.com", style: TextStyle(color: Color.fromARGB(255, 255, 255, 255))),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.phone, color: Color.fromARGB(255, 255, 255, 255)),
                    Text("Telefone: (11) 98765-4321", style: TextStyle(color: Color.fromARGB(255, 255, 255, 255))),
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
