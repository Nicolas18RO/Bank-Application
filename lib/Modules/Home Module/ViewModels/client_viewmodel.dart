import 'package:flutter/material.dart';

class ClientViewModel extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  List<Client> clients = [];
  bool isLoading = false;

  Future<void> loadClients() async {
    isLoading = true;
    notifyListeners();
    clients = await _apiService.fetchClients();
    isLoading = false;
    notifyListeners();
  }
}
