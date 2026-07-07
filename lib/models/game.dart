class Game {
  final int id;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Game && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
  final String name;
  final String slug;
  final String? description;
  final String? icon;
  final String? banner;
  final String? publisher;
  final String? genre;
  final bool isActive;
  final DateTime? createdAt;

  Game({
    required this.id,
    required this.name,
    required this.slug,
    this.description,
    this.icon,
    this.banner,
    this.publisher,
    this.genre,
    this.isActive = true,
    this.createdAt,
  });

  factory Game.fromJson(Map<String, dynamic> json) {
    return Game(
      id: json['id'],
      name: json['name'],
      slug: json['slug'],
      description: json['description'],
      icon: json['icon'],
      banner: json['banner'],
      publisher: json['publisher'],
      genre: json['genre'],
      isActive: json['is_active'] ?? true,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'description': description,
      'icon': icon,
      'banner': banner,
      'publisher': publisher,
      'genre': genre,
      'is_active': isActive,
      'created_at': createdAt?.toIso8601String(),
    };
  }
}
