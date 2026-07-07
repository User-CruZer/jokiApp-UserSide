class Profile {
  final int id;
  final int userId;
  final String? bio;
  final String? phoneAlternate;
  final String? address;
  final String? city;
  final String? country;
  final DateTime? birthDate;

  Profile({
    required this.id,
    required this.userId,
    this.bio,
    this.phoneAlternate,
    this.address,
    this.city,
    this.country,
    this.birthDate,
  });

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      id: json['id'],
      userId: json['user_id'],
      bio: json['bio'],
      phoneAlternate: json['phone_alternate'],
      address: json['address'],
      city: json['city'],
      country: json['country'],
      birthDate: json['birth_date'] != null
          ? DateTime.tryParse(json['birth_date'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'bio': bio,
      'phone_alternate': phoneAlternate,
      'address': address,
      'city': city,
      'country': country,
      'birth_date': birthDate?.toIso8601String(),
    };
  }

  Profile copyWith({
    int? id,
    int? userId,
    String? bio,
    String? phoneAlternate,
    String? address,
    String? city,
    String? country,
    DateTime? birthDate,
  }) {
    return Profile(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      bio: bio ?? this.bio,
      phoneAlternate: phoneAlternate ?? this.phoneAlternate,
      address: address ?? this.address,
      city: city ?? this.city,
      country: country ?? this.country,
      birthDate: birthDate ?? this.birthDate,
    );
  }
}
