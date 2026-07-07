import 'package:flutter/foundation.dart';
import '../models/order.dart';
import '../models/order_progress.dart';
import '../models/review.dart';
import '../services/data_service.dart';
import '../services/cart_service.dart';

class CustomerProvider extends ChangeNotifier {
  final CartService cartService = CartService();

  List<Order> _orders = [];
  Order? _currentOrder;
  List<Order> _activeOrders = [];

  List<Order> get orders => _orders;
  Order? get currentOrder => _currentOrder;
  List<Order> get activeOrders => _activeOrders;
  int get totalOrders => _orders.length;
  double get totalSpent {
    return _orders
        .where((o) => o.status == 'completed')
        .fold(0.0, (sum, o) => sum + o.total);
  }

  void loadOrders(int customerId) {
    _orders = DataService.getOrdersByCustomer(customerId);
    _activeOrders = _orders
        .where((o) =>
            o.status == 'pending' ||
            o.status == 'confirmed' ||
            o.status == 'accepted' ||
            o.status == 'in_progress')
        .toList();
    notifyListeners();
  }

  void loadOrder(int orderId) {
    _currentOrder = DataService.getOrderById(orderId);
    notifyListeners();
  }

  Order createOrder({
    required int customerId,
    required int gameId,
    required int serviceId,
    int? jockeyId,
    String? gameUsername,
    String? gamePassword,
    String? gameUid,
    String? gameServer,
    String? notes,
  }) {
    final order = DataService.createOrder(
      customerId: customerId,
      gameId: gameId,
      serviceId: serviceId,
      jockeyId: jockeyId,
      gameUsername: gameUsername,
      gamePassword: gamePassword,
      gameUid: gameUid,
      gameServer: gameServer,
      notes: notes,
    );
    loadOrders(customerId);
    return order;
  }

  void cancelOrder(int orderId, {String? reason, int? cancelledBy}) {
    DataService.cancelOrder(orderId,
        reason: reason, cancelledBy: cancelledBy);

    final order = DataService.getOrderById(orderId);
    if (order != null && _orders.any((o) => o.id == orderId)) {
      final index = _orders.indexWhere((o) => o.id == orderId);
      if (index != -1) {
        _orders[index] = order;
      }
    }

    _activeOrders = _orders
        .where((o) =>
            o.status == 'pending' ||
            o.status == 'confirmed' ||
            o.status == 'accepted' ||
            o.status == 'in_progress')
        .toList();

    if (_currentOrder?.id == orderId) {
      _currentOrder = order;
    }

    notifyListeners();
  }

  void submitReview({
    required int orderId,
    required int customerId,
    int? jockeyId,
    int? gameId,
    int? serviceId,
    required int rating,
    String? reviewText,
  }) {
    DataService.addReview(
      orderId: orderId,
      customerId: customerId,
      jockeyId: jockeyId,
      gameId: gameId,
      serviceId: serviceId,
      rating: rating,
      reviewText: reviewText,
    );
  }

  List<Review> getMyReviews(int customerId) {
    return DataService.getReviewsByCustomer(customerId);
  }

  List<OrderProgress> getProgresses(int orderId) {
    return DataService.getProgresses(orderId);
  }
}
