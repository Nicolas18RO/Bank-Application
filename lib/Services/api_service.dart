import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  final String baseUrl = 'https://tu-backend.com/api';

  Future<List<Client>> fetchClients() async {
    final response = await http.get(Uri.parse('$baseUrl/clients'));
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => Client.fromJson(e)).toList();
    } else {
      throw Exception('Error al obtener clientes');
    }
  }
  // ...otros métodos
}
