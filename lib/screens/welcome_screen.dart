import 'package:flutter/material.dart';
import 'client_list_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bienvenida'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Bienvenido a la App de Gestión de Clientes',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Navegar al segundo estado: Listado de clientes
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ClientListScreen()),
                );
              },
              child: const Text('Ver Clientes'),
            ),
          ],
        ),
      ),
    );
  }
}
