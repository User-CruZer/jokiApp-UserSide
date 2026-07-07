import 'service_category.dart';

class Service {
  final int id;
  final int gameId;
  final int serviceCategoryId;
  final String type;
  final String subType;
  final String name;
  final String slug;
  final String? description;
  final double price;
  final double? discountPrice;
  final String? estimatedDuration;
  final String? requirements;
  final String? whatsIncluded;
  final String? thumbnail;
  final bool isActive;
  final bool isFeatured;
  final ServiceCategory? serviceCategory;
  final DateTime? createdAt;

  Service({
    required this.id,
    required this.gameId,
    required this.serviceCategoryId,
    required this.type,
    required this.subType,
    required this.name,
    required this.slug,
    this.description,
    required this.price,
    this.discountPrice,
    this.estimatedDuration,
    this.requirements,
    this.whatsIncluded,
    this.thumbnail,
    this.isActive = true,
    this.isFeatured = false,
    this.serviceCategory,
    this.createdAt,
  });

  bool get hasDiscount =>
      discountPrice != null && discountPrice! > 0 && discountPrice! < price;

  double get discountedPrice => hasDiscount ? discountPrice! : price;

  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      id: json['id'],
      gameId: json['game_id'],
      serviceCategoryId: json['service_category_id'],
      type: json['type'],
      subType: json['sub_type'],
      name: json['name'],
      slug: json['slug'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
      discountPrice: json['discount_price'] != null
          ? (json['discount_price'] as num).toDouble()
          : null,
      estimatedDuration: json['estimated_duration'],
      requirements: json['requirements'],
      whatsIncluded: json['whats_included'],
      thumbnail: json['thumbnail'],
      isActive: json['is_active'] ?? true,
      isFeatured: json['is_featured'] ?? false,
      serviceCategory: json['service_category'] != null
          ? ServiceCategory.fromJson(json['service_category'])
          : null,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'game_id': gameId,
      'service_category_id': serviceCategoryId,
      'type': type,
      'sub_type': subType,
      'name': name,
      'slug': slug,
      'description': description,
      'price': price,
      'discount_price': discountPrice,
      'estimated_duration': estimatedDuration,
      'requirements': requirements,
      'whats_included': whatsIncluded,
      'thumbnail': thumbnail,
      'is_active': isActive,
      'is_featured': isFeatured,
      'service_category': serviceCategory?.toJson(),
      'created_at': createdAt?.toIso8601String(),
    };
  }
}
