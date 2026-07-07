import 'user.dart';
import 'order.dart';

class OrderProgress {
  final int id;
  final int orderId;
  final int jockeyId;
  final String description;
  final int progressPercentage;
  final User? jockey;
  final Order? order;
  final DateTime? createdAt;

  OrderProgress({
    required this.id,
    required this.orderId,
    required this.jockeyId,
    required this.description,
    required this.progressPercentage,
    this.jockey,
    this.order,
    this.createdAt,
  });

  factory OrderProgress.fromJson(Map<String, dynamic> json) {
    return OrderProgress(
      id: json['id'],
      orderId: json['order_id'],
      jockeyId: json['jockey_id'],
      description: json['description'],
      progressPercentage: json['progress_percentage'],
      jockey: json['jockey'] != null ? User.fromJson(json['jockey']) : null,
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
      'jockey_id': jockeyId,
      'description': description,
      'progress_percentage': progressPercentage,
      'jockey': jockey?.toJson(),
      'order': order?.toJson(),
      'created_at': createdAt?.toIso8601String(),
    };
  }
}
