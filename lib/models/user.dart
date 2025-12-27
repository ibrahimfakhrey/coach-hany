class User {
  final int id;
  final String name;
  final String phone;
  final bool isPaid;

  User({
    required this.id,
    required this.name,
    required this.phone,
    required this.isPaid,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      isPaid: json['is_paid'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'is_paid': isPaid,
    };
  }
}
