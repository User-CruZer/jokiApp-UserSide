import 'user.dart';
import 'game.dart';
import 'service.dart';
import 'enums/order_status_enum.dart';

class Order {
  final int id;
  final String orderCode;
  final int customerId;
  final int? jockeyId;
  final int gameId;
  final int serviceId;
  final double price;
  final double fee;
  final double total;
  final String? gameUsername;
  final String? gamePassword;
  final String? gameUid;
  final String? gameServer;
  final String? notes;
  final String? estimatedTime;
  final String status;
  final DateTime? acceptedAt;
  final DateTime? completedAt;
  final DateTime? cancelledAt;
  final String? cancellationReason;
  final bool credentialVisible;
  final User? customer;
  final User? jockey;
  final Game? game;
  final Service? service;
  final DateTime? createdAt;

  Order({
    required this.id,
    required this.orderCode,
    required this.customerId,
    this.jockeyId,
    required this.gameId,
    required this.serviceId,
    required this.price,
    required this.fee,
    required this.total,
    this.gameUsername,
    this.gamePassword,
    this.gameUid,
    this.gameServer,
    this.notes,
    this.estimatedTime,
    required this.status,
    this.acceptedAt,
    this.completedAt,
    this.cancelledAt,
    this.cancellationReason,
    this.credentialVisible = true,
    this.customer,
    this.jockey,
    this.game,
    this.service,
    this.createdAt,
  });

  String get statusLabel {
    return OrderStatusEnum.fromString(status).label;
  }

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      orderCode: json['order_code'],
      customerId: json['customer_id'],
      jockeyId: json['jockey_id'],
      gameId: json['game_id'],
      serviceId: json['service_id'],
      price: (json['price'] as num).toDouble(),
      fee: (json['fee'] as num).toDouble(),
      total: (json['total'] as num).toDouble(),
      gameUsername: json['game_username'],
      gamePassword: json['game_password'],
      gameUid: json['game_uid'],
      gameServer: json['game_server'],
      notes: json['notes'],
      estimatedTime: json['estimated_time'],
      status: json['status'],
      acceptedAt: json['accepted_at'] != null
          ? DateTime.tryParse(json['accepted_at'])
          : null,
      completedAt: json['completed_at'] != null
          ? DateTime.tryParse(json['completed_at'])
          : null,
      cancelledAt: json['cancelled_at'] != null
          ? DateTime.tryParse(json['cancelled_at'])
          : null,
      cancellationReason: json['cancellation_reason'],
      credentialVisible: json['credential_visible'] ?? true,
      customer: json['customer'] != null
          ? User.fromJson(json['customer'])
          : null,
      jockey:
          json['jockey'] != null ? User.fromJson(json['jockey']) : null,
      game: json['game'] != null ? Game.fromJson(json['game']) : null,
      service: json['service'] != null
          ? Service.fromJson(json['service'])
          : null,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'order_code': orderCode,
      'customer_id': customerId,
      'jockey_id': jockeyId,
      'game_id': gameId,
      'service_id': serviceId,
      'price': price,
      'fee': fee,
      'total': total,
      'game_username': gameUsername,
      'game_password': gamePassword,
      'game_uid': gameUid,
      'game_server': gameServer,
      'notes': notes,
      'estimated_time': estimatedTime,
      'status': status,
      'accepted_at': acceptedAt?.toIso8601String(),
      'completed_at': completedAt?.toIso8601String(),
      'cancelled_at': cancelledAt?.toIso8601String(),
      'cancellation_reason': cancellationReason,
      'credential_visible': credentialVisible,
      'customer': customer?.toJson(),
      'jockey': jockey?.toJson(),
      'game': game?.toJson(),
      'service': service?.toJson(),
      'created_at': createdAt?.toIso8601String(),
    };
  }

  Order copyWith({
    int? id,
    String? orderCode,
    int? customerId,
    int? jockeyId,
    int? gameId,
    int? serviceId,
    double? price,
    double? fee,
    double? total,
    String? gameUsername,
    String? gamePassword,
    String? gameUid,
    String? gameServer,
    String? notes,
    String? estimatedTime,
    String? status,
    DateTime? acceptedAt,
    DateTime? completedAt,
    DateTime? cancelledAt,
    String? cancellationReason,
    bool? credentialVisible,
    User? customer,
    User? jockey,
    Game? game,
    Service? service,
    DateTime? createdAt,
  }) {
    return Order(
      id: id ?? this.id,
      orderCode: orderCode ?? this.orderCode,
      customerId: customerId ?? this.customerId,
      jockeyId: jockeyId ?? this.jockeyId,
      gameId: gameId ?? this.gameId,
      serviceId: serviceId ?? this.serviceId,
      price: price ?? this.price,
      fee: fee ?? this.fee,
      total: total ?? this.total,
      gameUsername: gameUsername ?? this.gameUsername,
      gamePassword: gamePassword ?? this.gamePassword,
      gameUid: gameUid ?? this.gameUid,
      gameServer: gameServer ?? this.gameServer,
      notes: notes ?? this.notes,
      estimatedTime: estimatedTime ?? this.estimatedTime,
      status: status ?? this.status,
      acceptedAt: acceptedAt ?? this.acceptedAt,
      completedAt: completedAt ?? this.completedAt,
      cancelledAt: cancelledAt ?? this.cancelledAt,
      cancellationReason: cancellationReason ?? this.cancellationReason,
      credentialVisible: credentialVisible ?? this.credentialVisible,
      customer: customer ?? this.customer,
      jockey: jockey ?? this.jockey,
      game: game ?? this.game,
      service: service ?? this.service,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
