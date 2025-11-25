class Product {
  final String id;
  final String clientId;
  final String accountNumber;
  final String accountType; // e.g., 'Ahorros', 'Corriente'
  final double balance;

  Product({
    required this.id,
    required this.clientId,
    required this.accountNumber,
    required this.accountType,
    required this.balance,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      clientId: json['clientId'],
      accountNumber: json['accountNumber'],
      accountType: json['accountType'],
      // Asegúrate de que el balance se maneje como un double
      balance: (json['balance'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'clientId': clientId,
        'accountNumber': accountNumber,
        'accountType': accountType,
        'balance': balance,
      };

  // Método para devolver una nueva instancia con un balance actualizado
  Product copyWith({double? balance}) {
    return Product(
      id: id,
      clientId: clientId,
      accountNumber: accountNumber,
      accountType: accountType,
      balance: balance ?? this.balance,
    );
  }
}
