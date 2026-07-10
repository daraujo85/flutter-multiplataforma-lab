// Projeto-lab: Flutter Multiplataforma — Garagem do Código
// Rode com: flutter pub get && flutter run

import 'package:flutter/material.dart';

void main() {
  runApp(const AppLab());
}

class AppLab extends StatelessWidget {
  const AppLab({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Multiplataforma',
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _contador = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Multiplataforma')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Olá! Projeto-lab da Garagem do Código.'),
            const SizedBox(height: 16),
            Text('Você clicou $_contador vez(es)'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => _contador++),
        child: const Icon(Icons.add),
      ),
    );
  }
}
