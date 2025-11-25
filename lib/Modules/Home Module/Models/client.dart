class Customer {
  final String id;
  final String name;
  final String email;

  Customer({
    required this.id,
    required this.name,
    required this.email,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: json["id"].toString(),
      name: json["name"],
      email: json["email"],
    );
  }
}
