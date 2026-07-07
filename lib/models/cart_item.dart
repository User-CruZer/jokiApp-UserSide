class CartItem {
  final String id;
  final int serviceId;
  final int gameId;
  final int? jockeyId;
  final String? notes;

  CartItem({
    required this.id,
    required this.serviceId,
    required this.gameId,
    this.jockeyId,
    this.notes,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'],
      serviceId: json['service_id'],
      gameId: json['game_id'],
      jockeyId: json['jockey_id'],
      notes: json['notes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'service_id': serviceId,
      'game_id': gameId,
      'jockey_id': jockeyId,
      'notes': notes,
    };
  }

  CartItem copyWith({
    String? id,
    int? serviceId,
    int? gameId,
    int? jockeyId,
    String? notes,
  }) {
    return CartItem(
      id: id ?? this.id,
      serviceId: serviceId ?? this.serviceId,
      gameId: gameId ?? this.gameId,
      jockeyId: jockeyId ?? this.jockeyId,
      notes: notes ?? this.notes,
    );
  }
}
