class Queue {
  final int id;
  final int orderId;
  final int jockeyId;
  final int position;
  final int estimatedMinutes;
  final String status;
  final DateTime? createdAt;

  Queue({
    required this.id,
    required this.orderId,
    required this.jockeyId,
    required this.position,
    required this.estimatedMinutes,
    required this.status,
    this.createdAt,
  });

  factory Queue.fromJson(Map<String, dynamic> json) {
    return Queue(
      id: json['id'],
      orderId: json['order_id'],
      jockeyId: json['jockey_id'],
      position: json['position'],
      estimatedMinutes: json['estimated_minutes'],
      status: json['status'],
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
      'position': position,
      'estimated_minutes': estimatedMinutes,
      'status': status,
      'created_at': createdAt?.toIso8601String(),
    };
  }
}
