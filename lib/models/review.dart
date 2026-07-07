import 'user.dart';
import 'game.dart';
import 'service.dart';
import 'order.dart';

class Review {
  final int id;
  final int orderId;
  final int customerId;
  final int? jockeyId;
  final int? gameId;
  final int? serviceId;
  final int rating;
  final String? reviewText;
  final String? image;
  final bool isApproved;
  final bool isFlagged;
  final User? customer;
  final User? jockey;
  final Game? game;
  final Service? service;
  final Order? order;
  final DateTime? createdAt;

  Review({
    required this.id,
    required this.orderId,
    required this.customerId,
    this.jockeyId,
    this.gameId,
    this.serviceId,
    required this.rating,
    this.reviewText,
    this.image,
    this.isApproved = true,
    this.isFlagged = false,
    this.customer,
    this.jockey,
    this.game,
    this.service,
    this.order,
    this.createdAt,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'],
      orderId: json['order_id'],
      customerId: json['customer_id'],
      jockeyId: json['jockey_id'],
      gameId: json['game_id'],
      serviceId: json['service_id'],
      rating: json['rating'],
      reviewText: json['review_text'],
      image: json['image'],
      isApproved: json['is_approved'] ?? true,
      isFlagged: json['is_flagged'] ?? false,
      customer: json['customer'] != null
          ? User.fromJson(json['customer'])
          : null,
      jockey:
          json['jockey'] != null ? User.fromJson(json['jockey']) : null,
      game: json['game'] != null ? Game.fromJson(json['game']) : null,
      service: json['service'] != null
          ? Service.fromJson(json['service'])
          : null,
      order: json['order'] != null ? Order.fromJson(json['order']) : null,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'order_id': orderId,
      'customer_id': customerId,
      'jockey_id': jockeyId,
      'game_id': gameId,
      'service_id': serviceId,
      'rating': rating,
      'review_text': reviewText,
      'image': image,
      'is_approved': isApproved,
      'is_flagged': isFlagged,
      'customer': customer?.toJson(),
      'jockey': jockey?.toJson(),
      'game': game?.toJson(),
      'service': service?.toJson(),
      'order': order?.toJson(),
      'created_at': createdAt?.toIso8601String(),
    };
  }
}
