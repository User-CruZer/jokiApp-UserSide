class User {
  final int id;
  final String name;
  final String email;
  final String? avatar;
  final String? phone;
  final String role;
  final String status;
  final bool emailVerifiedAt;
  final DateTime? createdAt;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.avatar,
    this.phone,
    this.role = 'customer',
    this.status = 'active',
    this.emailVerifiedAt = false,
    this.createdAt,
  });

  bool get isCustomer => role == 'customer';
  bool get isActive => status == 'active';

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      avatar: json['avatar'],
      phone: json['phone'],
      role: json['role'] ?? 'customer',
      status: json['status'] ?? 'active',
      emailVerifiedAt: json['email_verified_at'] ?? false,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'avatar': avatar,
      'phone': phone,
      'role': role,
      'status': status,
      'email_verified_at': emailVerifiedAt,
      'created_at': createdAt?.toIso8601String(),
    };
  }

  User copyWith({
    int? id,
    String? name,
    String? email,
    String? avatar,
    String? phone,
    String? role,
    String? status,
    bool? emailVerifiedAt,
    DateTime? createdAt,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatar: avatar ?? this.avatar,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      status: status ?? this.status,
      emailVerifiedAt: emailVerifiedAt ?? this.emailVerifiedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
