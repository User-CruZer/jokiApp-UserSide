import 'user.dart';
import 'order.dart';

class OrderStatus {
  final int id;
  final int orderId;
  final String status;
  final String? note;
  final int? changedBy;
  final User? changedByUser;
  final Order? order;
  final DateTime? createdAt;

  OrderStatus({
    required this.id,
    required this.orderId,
    required this.status,
    this.note,
    this.changedBy,
    this.changedByUser,
    this.order,
    this.createdAt,
  });

  factory OrderStatus.fromJson(Map<String, dynamic> json) {
    return OrderStatus(
      id: json['id'],
      orderId: json['order_id'],
      status: json['status'],
      note: json['note'],
      changedBy: json['changed_by'],
      changedByUser: json['changed_by_user'] != null
          ? User.fromJson(json['changed_by_user'])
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
      'status': status,
      'note': note,
      'changed_by': changedBy,
      'changed_by_user': changedByUser?.toJson(),
      'order': order?.toJson(),
      'created_at': createdAt?.toIso8601String(),
    };
  }
}
