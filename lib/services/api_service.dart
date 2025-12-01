import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/usuario_model.dart';

class ApiService {
  // URL base de la API.
  // Nota: Para Android Emulator usar 'http://10.0.2.2:3000/api'
  // Para iOS Simulator o Web usar 'http://localhost:3000/api'
  // Aquí usaremos localhost como se solicitó, pero ten en cuenta esto si pruebas en Android.
  static const String baseUrl = 'http://10.0.2.2:3000/api';

  /// Obtiene la lista de todos los usuarios.
  ///
  /// Retorna una lista de objetos [Usuario].
  Future<List<Usuario>> getUsuarios() async {
    final response = await http.get(Uri.parse('$baseUrl/usuarios'));

    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      List<Usuario> usuarios = body
          .map((dynamic item) => Usuario.fromJson(item))
          .toList();
      return usuarios;
    } else {
      throw Exception('Fallo al cargar los usuarios');
    }
  }

  /// Obtiene un usuario específico por su ID.
  ///
  /// Retorna un objeto [Usuario].
  Future<Usuario> getUsuario(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/usuarios/$id'));

    if (response.statusCode == 200) {
      return Usuario.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Fallo al cargar el usuario');
    }
  }

  /// Crea un nuevo usuario.
  ///
  /// Retorna el [Usuario] creado.
  Future<Usuario> createUsuario(Usuario usuario) async {
    final response = await http.post(
      Uri.parse('$baseUrl/usuarios'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(usuario.toJson()),
    );

    if (response.statusCode == 201) {
      return Usuario.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Fallo al crear el usuario: ${response.statusCode} - ${response.body}');
    }
  }

  /// Actualiza un usuario existente.
  ///
  /// Retorna el [Usuario] actualizado o un mensaje de éxito.
  Future<void> updateUsuario(int id, Usuario usuario) async {
    final response = await http.put(
      Uri.parse('$baseUrl/usuarios/$id'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(usuario.toJson()),
    );

    if (response.statusCode != 200) {
      throw Exception('Fallo al actualizar el usuario: ${response.statusCode} - ${response.body}');
    }
  }

  /// Elimina un usuario por su ID.
  Future<void> deleteUsuario(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/usuarios/$id'));

    if (response.statusCode != 200) {
      throw Exception('Fallo al eliminar el usuario');
    }
  }
}
