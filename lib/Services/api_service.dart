import 'package:bank_application/Modules/Home%20Module/Models/client.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../Modules/Home Module/Models/product.dart';

class ApiService {
  final String baseUrl = 'http://localhost:4000';

  // ===============================
  // 1. CREAR CUSTOMER
  // ===============================
  Future<Customer> createCustomer(String name, String email) async {
    final response = await http.post(
      Uri.parse('$baseUrl/customers'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'name': name, 'email': email}),
    );

    if (response.statusCode == 201) {
      return Customer.fromJson(json.decode(response.body));
    } else {
      throw Exception('Error al crear customer: ${response.body}');
    }
  }

  // ===============================
  // 2. OBTENER TODOS LOS CUSTOMERS
  // ===============================
  Future<List<Customer>> fetchCustomers() async {
    final response = await http.get(Uri.parse('$baseUrl/customers'));

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => Customer.fromJson(e)).toList();
    } else {
      throw Exception('Error al obtener customers: ${response.body}');
    }
  }

  // ===============================
  // 2.1 OBTENER CUSTOMER POR ID
  // ===============================
  Future<Customer> fetchCustomerById(String customerId) async {
    final response = await http.get(Uri.parse('$baseUrl/customers'));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      final customerJson = data.firstWhere(
          (c) => c["id"].toString() == customerId,
          orElse: () => null);

      if (customerJson == null) {
        throw Exception("Customer no encontrado");
      }

      return Customer.fromJson(customerJson);
    } else {
      throw Exception("Error al obtener customer: ${response.body}");
    }
  }

  // ===============================
  // 3. CREAR PRODUCTO PARA CUSTOMER
  // ===============================
  Future<Product> createProduct(
      String customerId, String accountType, double initialBalance) async {
    final response = await http.post(
      Uri.parse('$baseUrl/products'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'customerId': customerId,
        'accountType': accountType,
        'balance': initialBalance,
      }),
    );

    if (response.statusCode == 201) {
      return Product.fromJson(json.decode(response.body));
    } else {
      throw Exception('Error al crear producto: ${response.body}');
    }
  }

  // ===============================
  // 4. OBTENER PRODUCTOS DE CUSTOMER
  // ===============================
  Future<List<Product>> fetchCustomerProducts(String customerId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/products/by-customer/$customerId'),
    );

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => Product.fromJson(e)).toList();
    } else {
      throw Exception(
        'Error al obtener productos del customer: ${response.body}',
      );
    }
  }

  // ===============================
  // 5. TRANSACCIONES
  // ===============================
  Future<Product> performTransaction(
      String productId, double amount, String type) async {
    late String endpoint;

    if (type == 'deposit') {
      endpoint = '$baseUrl/products/$productId/deposit';
    } else if (type == 'withdraw') {
      endpoint = '$baseUrl/products/$productId/withdraw';
    } else {
      throw Exception('Tipo de transacción no válido');
    }

    final response = await http.post(
      Uri.parse(endpoint),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'amount': amount}),
    );

    if (response.statusCode == 200) {
      return Product.fromJson(json.decode(response.body));
    } else {
      throw Exception('Error al realizar transacción: ${response.body}');
    }
  }

  // ===============================
  // 6. OBTENER PRODUCTO POR ID
  // ===============================
  Future<Product> getProductById(String productId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/products/$productId'),
    );

    if (response.statusCode == 200) {
      return Product.fromJson(json.decode(response.body));
    } else {
      throw Exception('Error al obtener producto: ${response.body}');
    }
  }
}
