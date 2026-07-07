class CompanyInfo {
  final String name;
  final String tagline;
  final String description;
  final String? vision;
  final String? mission;
  final String email;
  final String phone;
  final String? whatsapp;
  final String? address;
  final String? city;
  final String? country;
  final String? website;
  final String? instagram;
  final String? twitter;
  final String? discord;
  final int? foundedYear;
  final int totalCustomers;
  final int totalJockeys;
  final int totalOrdersCompleted;
  final double averageRating;

  CompanyInfo({
    required this.name,
    required this.tagline,
    required this.description,
    this.vision,
    this.mission,
    required this.email,
    required this.phone,
    this.whatsapp,
    this.address,
    this.city,
    this.country,
    this.website,
    this.instagram,
    this.twitter,
    this.discord,
    this.foundedYear,
    this.totalCustomers = 0,
    this.totalJockeys = 0,
    this.totalOrdersCompleted = 0,
    this.averageRating = 0.0,
  });

  factory CompanyInfo.fromJson(Map<String, dynamic> json) {
    return CompanyInfo(
      name: json['name'],
      tagline: json['tagline'],
      description: json['description'],
      vision: json['vision'],
      mission: json['mission'],
      email: json['email'],
      phone: json['phone'],
      whatsapp: json['whatsapp'],
      address: json['address'],
      city: json['city'],
      country: json['country'],
      website: json['website'],
      instagram: json['instagram'],
      twitter: json['twitter'],
      discord: json['discord'],
      foundedYear: json['founded_year'],
      totalCustomers: json['total_customers'] ?? 0,
      totalJockeys: json['total_jockeys'] ?? 0,
      totalOrdersCompleted: json['total_orders_completed'] ?? 0,
      averageRating: (json['average_rating'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'tagline': tagline,
      'description': description,
      'vision': vision,
      'mission': mission,
      'email': email,
      'phone': phone,
      'whatsapp': whatsapp,
      'address': address,
      'city': city,
      'country': country,
      'website': website,
      'instagram': instagram,
      'twitter': twitter,
      'discord': discord,
      'founded_year': foundedYear,
      'total_customers': totalCustomers,
      'total_jockeys': totalJockeys,
      'total_orders_completed': totalOrdersCompleted,
      'average_rating': averageRating,
    };
  }
}
