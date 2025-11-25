import 'package:flutter/material.dart';
import 'package:bank_application/Modules/Home%20Module/Models/client.dart';
import 'package:bank_application/Modules/Home%20Module/Models/product.dart';
import 'package:bank_application/Services/api_service.dart';

class BankOperationsViewModel extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  bool _isLoading = false;
  String _errorMessage = '';
  Customer? _currentClient;
  List<Product> _clientProducts = [];

  bool hasLoadedProducts = false;

  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  Customer? get currentClient => _currentClient;
  List<Product> get clientProducts => _clientProducts;

  Future<void> loadClientData(String clientId) async {
    _setLoading(true);
    _errorMessage = '';
    hasLoadedProducts = false;

    try {
      _currentClient = await _apiService.fetchCustomerById(clientId);
      _clientProducts = await _apiService.fetchCustomerProducts(clientId);

      _errorMessage = "";
      hasLoadedProducts = true;
    } catch (e) {
      _errorMessage = "Error conectando con el servidor.";
      _clientProducts = [];
      hasLoadedProducts = true;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> performTransaction(
      String productId, double amount, String type) async {
    _setLoading(true);
    _errorMessage = '';

    try {
      final updatedProduct =
          await _apiService.performTransaction(productId, amount, type);

      _clientProducts = _clientProducts.map((product) {
        return product.id == productId ? updatedProduct : product;
      }).toList();

      _errorMessage = "";
    } catch (e) {
      _errorMessage = "No se pudo realizar la transacción.";
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
