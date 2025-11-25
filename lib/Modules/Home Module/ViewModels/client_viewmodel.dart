import 'package:flutter/material.dart';
import 'package:bank_application/Services/api_service.dart';
import 'package:bank_application/Modules/Home%20Module/Models/client.dart';

class ClientViewModel extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Customer> clients = [];
  bool _isLoading = false;
  String _message = '';

  bool get isLoading => _isLoading;
  String get message => _message;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setMessage(String msg) {
    _message = msg;
    notifyListeners();
  }

  Future<void> loadClients() async {
    _setLoading(true);

    try {
      clients = await _apiService.fetchCustomers();
      _setMessage(""); // Sin error
    } catch (e) {
      _setMessage("Error al cargar clientes.");
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> createClient(String name, String email) async {
    _setLoading(true);
    _setMessage("");

    try {
      final newClient = await _apiService.createCustomer(name, email);

      clients.add(newClient);
      notifyListeners();

      _setMessage("Cliente '${newClient.name}' creado exitosamente.");
      return true;
    } catch (e) {
      _setMessage("Error al crear cliente.");
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> createProductForClient(
      String clientId, String accountType) async {
    _setLoading(true);
    _setMessage("");

    try {
      await _apiService.createProduct(clientId, accountType, 0.0);

      _setMessage("Producto '$accountType' creado exitosamente.");
      return true;
    } catch (e) {
      _setMessage("Error al crear producto.");
      return false;
    } finally {
      _setLoading(false);
    }
  }
}
