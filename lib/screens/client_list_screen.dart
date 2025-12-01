import 'package:flutter/material.dart';
import '../models/usuario_model.dart';
import '../services/api_service.dart';
import 'client_detail_screen.dart';

class ClientListScreen extends StatefulWidget {
  const ClientListScreen({super.key});

  @override
  State<ClientListScreen> createState() => _ClientListScreenState();
}

class _ClientListScreenState extends State<ClientListScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<Usuario>> _usuariosFuture;

  @override
  void initState() {
    super.initState();
    _refreshUsuarios();
  }

  void _refreshUsuarios() {
    setState(() {
      _usuariosFuture = _apiService.getUsuarios();
    });
  }

  void _deleteUsuario(int id) async {
    try {
      await _apiService.deleteUsuario(id);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Usuario eliminado correctamente')),
        );
        _refreshUsuarios();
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
        title: const Text('Listado de Clientes'),
      ),
      body: FutureBuilder<List<Usuario>>(
        future: _usuariosFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No hay clientes registrados.'));
          } else {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final usuario = snapshot.data![index];
                return ListTile(
                  title: Text('${usuario.primerNombre} ${usuario.primerApellido}'),
                  subtitle: Text('ID: ${usuario.id}'),
                  onTap: () {
                    // Navegar al detalle del cliente
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ClientDetailScreen(usuarioId: usuario.id!),
                      ),
                    ).then((_) => _refreshUsuarios()); // Refrescar al volver
                  },
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      // Confirmar borrado (opcional, pero buena práctica, aunque el requerimiento dice "botón para borrar... snack bar reaccionaria")
                      // El requerimiento dice "colocar una snack bar reaccionaria para confirmar el borrao del usuario".
                      // Asumo que se refiere a mostrar el snackbar DESPUÉS de borrar.
                      if (usuario.id != null) {
                        _deleteUsuario(usuario.id!);
                      }
                    },
                  ),
                );
              },
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Opcional: Botón para crear usuario, aunque no explícitamente pedido en este estado,
          // el estado 4 es edición/creación.
          // Dejaré esto pendiente o lo omito si no es requerido estrictamente en el listado.
          // El requerimiento no pide botón de crear en el listado, solo listar y borrar.
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
