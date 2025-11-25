import 'package:flutter/material.dart';
import 'package:bank_application/Modules/Home Module/Models/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white.withOpacity(0.95),
      elevation: 6,
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 20,
        ),
        leading: const Icon(Icons.account_balance_wallet,
            color: Color(0xFF4A00E0), size: 32),
        title: Text(
          product.accountType,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        subtitle: Text(
          "Cuenta: ${product.accountNumber}",
          style: const TextStyle(fontSize: 14),
        ),
        trailing: Text(
          "\$${product.balance.toStringAsFixed(2)}",
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF16234D),
          ),
        ),
      ),
    );
  }
}
