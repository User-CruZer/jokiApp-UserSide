import 'game.dart';

class ServiceCategory {
  final int id;
  final int gameId;
  final String name;
  final String slug;
  final String? description;
  final String? icon;
  final bool isActive;
  final Game? game;
  final DateTime? createdAt;

  ServiceCategory({
    required this.id,
    required this.gameId,
    required this.name,
    required this.slug,
    this.description,
    this.icon,
    this.isActive = true,
    this.game,
    this.createdAt,
  });

  factory ServiceCategory.fromJson(Map<String, dynamic> json) {
    return ServiceCategory(
      id: json['id'],
      gameId: json['game_id'],
      name: json['name'],
      slug: json['slug'],
      description: json['description'],
      icon: json['icon'],
      isActive: json['is_active'] ?? true,
      game: json['game'] != null ? Game.fromJson(json['game']) : null,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'game_id': gameId,
      'name': name,
      'slug': slug,
      'description': description,
      'icon': icon,
      'is_active': isActive,
      'game': game?.toJson(),
      'created_at': createdAt?.toIso8601String(),
    };
  }
}
