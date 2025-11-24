class Client {
  final String id;
  final String name;
  final String email;
  // ...otros campos

  Client({required this.id, required this.name, required this.email});

  factory Client.fromJson(Map<String, dynamic> json) => Client(
        id: json['id'],
        name: json['name'],
        email: json['email'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
      };
}
