import 'package:flutter/material.dart';
import '../models/usuario_model.dart';
import '../services/api_service.dart';
import 'edit_client_screen.dart';

class ClientDetailScreen extends StatefulWidget {
  final int usuarioId;

  const ClientDetailScreen({super.key, required this.usuarioId});

  @override
  State<ClientDetailScreen> createState() => _ClientDetailScreenState();
}

class _ClientDetailScreenState extends State<ClientDetailScreen> {
  final ApiService _apiService = ApiService();
  late Future<Usuario> _usuarioFuture;

  @override
  void initState() {
    super.initState();
    _refreshUsuario();
  }

  void _refreshUsuario() {
    setState(() {
      _usuarioFuture = _apiService.getUsuario(widget.usuarioId);
    });
  }

  void _deleteUsuario() async {
    try {
      await _apiService.deleteUsuario(widget.usuarioId);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Usuario eliminado correctamente')),
        );
        Navigator.pop(context); // Volver al listado
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al eliminar usuario: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del Cliente'),
      ),
      body: FutureBuilder<Usuario>(
        future: _usuarioFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData) {
            return const Center(child: Text('Usuario no encontrado'));
          } else {
            final usuario = snapshot.data!;
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('ID: ${usuario.id}', style: const TextStyle(fontSize: 18)),
                  const SizedBox(height: 10),
                  Text('Nombre: ${usuario.primerNombre}', style: const TextStyle(fontSize: 18)),
                  const SizedBox(height: 10),
                  Text('Apellido: ${usuario.primerApellido}', style: const TextStyle(fontSize: 18)),
                  const SizedBox(height: 10),
                  Text(
                    'Fecha de Nacimiento: ${usuario.fechaNacimiento?.toLocal().toString().split(' ')[0] ?? 'N/A'}',
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          // Navegar a la pantalla de edición
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => EditClientScreen(usuario: usuario),
                            ),
                          ).then((_) => _refreshUsuario()); // Refrescar al volver
                        },
                        icon: const Icon(Icons.edit),
                        label: const Text('Editar'),
                      ),
                      ElevatedButton.icon(
                        onPressed: _deleteUsuario,
                        icon: const Icon(Icons.delete),
                        label: const Text('Eliminar'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.redAccent,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
