import '../models/user.dart';
import '../models/profile.dart';
import '../models/game.dart';
import '../models/service_category.dart';
import '../models/service.dart';
import '../models/order.dart';
import '../models/order_status.dart';
import '../models/order_progress.dart';
import '../models/review.dart';
import '../models/company_info.dart';
import 'mock_data.dart';
import '../core/constants/constants.dart';
import '../core/utils/helpers.dart';

class DataService {
  static User? login(String email, String password) {
    final customers = MockData.users.where((u) => u.role == 'customer');
    if (customers.isEmpty) return null;
    return customers.first;
  }

  static User register(String name, String email, String role) {
    final user = User(
      id: MockData.nextId,
      name: name,
      email: email,
      role: role,
      createdAt: DateTime.now(),
    );
    MockData.users.add(user);

    final profile = Profile(
      id: MockData.nextId,
      userId: user.id,
    );
    MockData.profiles.add(profile);

    return user;
  }

  static User? getUserById(int id) {
    try {
      return MockData.users.firstWhere((u) => u.id == id);
    } catch (_) {
      return null;
    }
  }

  static List<User> getUsers() {
    return List.unmodifiable(MockData.users);
  }

  static List<User> getCustomers() {
    return MockData.users.where((u) => u.role == 'customer').toList();
  }

  static List<User> getJockeys() {
    return MockData.users.where((u) => u.role == 'jockey').toList();
  }

  static Profile? getProfileByUserId(int userId) {
    try {
      return MockData.profiles.firstWhere((p) => p.userId == userId);
    } catch (_) {
      return null;
    }
  }

  static void updateProfile(Profile profile) {
    final index = MockData.profiles.indexWhere((p) => p.id == profile.id);
    if (index != -1) {
      MockData.profiles[index] = profile;
    }
  }

  static void updateUser(User user) {
    final index = MockData.users.indexWhere((u) => u.id == user.id);
    if (index != -1) {
      MockData.users[index] = user;
    }
  }

  static List<Game> getActiveGames() {
    return MockData.games.where((g) => g.isActive).toList();
  }

  static List<Game> getAllGames() {
    return List.unmodifiable(MockData.games);
  }

  static Game? getGameById(int id) {
    try {
      return MockData.games.firstWhere((g) => g.id == id);
    } catch (_) {
      return null;
    }
  }

  static Game? getGameBySlug(String slug) {
    try {
      return MockData.games.firstWhere((g) => g.slug == slug);
    } catch (_) {
      return null;
    }
  }

  static List<ServiceCategory> getServiceCategories({int? gameId}) {
    var result = MockData.categories.where((c) => c.isActive);
    if (gameId != null) {
      result = result.where((c) => c.gameId == gameId);
    }
    return result.toList();
  }

  static List<Service> getServices({
    int? gameId,
    int? categoryId,
    bool? isFeatured,
  }) {
    var result = MockData.services.where((s) => s.isActive);
    if (gameId != null) {
      result = result.where((s) => s.gameId == gameId);
    }
    if (categoryId != null) {
      result = result.where((s) => s.serviceCategoryId == categoryId);
    }
    if (isFeatured != null) {
      result = result.where((s) => s.isFeatured == isFeatured);
    }
    return result.toList();
  }

  static Service? getServiceById(int id) {
    try {
      return MockData.services.firstWhere((s) => s.id == id);
    } catch (_) {
      return null;
    }
  }

  static Service? getServiceBySlug(String slug) {
    try {
      return MockData.services.firstWhere((s) => s.slug == slug);
    } catch (_) {
      return null;
    }
  }

  static List<Order> getOrdersByCustomer(int customerId) {
    return MockData.orders
        .where((o) => o.customerId == customerId)
        .toList()
      ..sort((a, b) => (b.createdAt ?? DateTime(2000))
          .compareTo(a.createdAt ?? DateTime(2000)));
  }

  static Order? getOrderById(int id) {
    try {
      return MockData.orders.firstWhere((o) => o.id == id);
    } catch (_) {
      return null;
    }
  }

  static Order createOrder({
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
    final service = getServiceById(serviceId);
    if (service == null) throw Exception('Service not found');

    final price = service.discountedPrice;
    final fee = price * AppConstants.feePercentage;
    final total = price + fee;

    final order = Order(
      id: MockData.nextId,
      orderCode: Helpers.generateOrderCode(),
      customerId: customerId,
      jockeyId: jockeyId,
      gameId: gameId,
      serviceId: serviceId,
      price: price,
      fee: fee,
      total: total,
      gameUsername: gameUsername,
      gamePassword: gamePassword,
      gameUid: gameUid,
      gameServer: gameServer,
      notes: notes,
      status: 'pending',
      customer: getUserById(customerId),
      game: getGameById(gameId),
      service: service,
      createdAt: DateTime.now(),
    );

    MockData.orders.add(order);
    MockData.orderStatuses.add(OrderStatus(
      id: MockData.nextId,
      orderId: order.id,
      status: 'pending',
      createdAt: DateTime.now(),
    ));

    return order;
  }

  static void updateOrderStatus(int orderId, String status,
      {String? note, int? changedBy}) {
    final index = MockData.orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      final old = MockData.orders[index];
      Map<String, dynamic> updates = {};
      updates['status'] = status;

      if (status == 'accepted') updates['accepted_at'] = DateTime.now();
      if (status == 'completed') updates['completed_at'] = DateTime.now();
      if (status == 'cancelled') updates['cancelled_at'] = DateTime.now();

      MockData.orders[index] = old.copyWith(
        status: status,
        acceptedAt: status == 'accepted' ? DateTime.now() : old.acceptedAt,
        completedAt: status == 'completed' ? DateTime.now() : old.completedAt,
        cancelledAt: status == 'cancelled' ? DateTime.now() : old.cancelledAt,
      );

      MockData.orderStatuses.add(OrderStatus(
        id: MockData.nextId,
        orderId: orderId,
        status: status,
        note: note,
        changedBy: changedBy,
        createdAt: DateTime.now(),
      ));
    }
  }

  static void cancelOrder(int orderId,
      {String? reason, int? cancelledBy}) {
    final order = getOrderById(orderId);
    if (order == null) return;

    if (order.status == 'pending' || order.status == 'confirmed') {
      updateOrderStatus(orderId, 'cancelled',
          note: reason, changedBy: cancelledBy);
      final index = MockData.orders.indexWhere((o) => o.id == orderId);
      if (index != -1) {
        MockData.orders[index] = MockData.orders[index].copyWith(
          status: 'cancelled',
          cancelledAt: DateTime.now(),
          cancellationReason: reason,
        );
      }
    }
  }

  static void addProgress({
    required int orderId,
    required int jockeyId,
    required String description,
    required int progressPercentage,
  }) {
    MockData.orderProgresses.add(OrderProgress(
      id: MockData.nextId,
      orderId: orderId,
      jockeyId: jockeyId,
      description: description,
      progressPercentage: progressPercentage,
      createdAt: DateTime.now(),
    ));

    if (progressPercentage >= 100) {
      updateOrderStatus(orderId, 'completed');
    }
  }

  static List<OrderProgress> getProgresses(int orderId) {
    return MockData.orderProgresses
        .where((p) => p.orderId == orderId)
        .toList()
      ..sort((a, b) => (a.createdAt ?? DateTime(2000))
          .compareTo(b.createdAt ?? DateTime(2000)));
  }

  static List<OrderStatus> getOrderStatuses(int orderId) {
    return MockData.orderStatuses
        .where((s) => s.orderId == orderId)
        .toList()
      ..sort((a, b) => (b.createdAt ?? DateTime(2000))
          .compareTo(a.createdAt ?? DateTime(2000)));
  }

  static Review addReview({
    required int orderId,
    required int customerId,
    int? jockeyId,
    int? gameId,
    int? serviceId,
    required int rating,
    String? reviewText,
  }) {
    final review = Review(
      id: MockData.nextId,
      orderId: orderId,
      customerId: customerId,
      jockeyId: jockeyId,
      gameId: gameId,
      serviceId: serviceId,
      rating: rating,
      reviewText: reviewText,
      customer: getUserById(customerId),
      createdAt: DateTime.now(),
    );
    MockData.reviews.add(review);
    return review;
  }

  static List<Review> getReviewsByCustomer(int customerId) {
    return MockData.reviews
        .where((r) => r.customerId == customerId)
        .toList()
      ..sort((a, b) => (b.createdAt ?? DateTime(2000))
          .compareTo(a.createdAt ?? DateTime(2000)));
  }

  static List<Review> getReviews({int? gameId, int? jockeyId}) {
    var result = MockData.reviews.where((r) => r.isApproved);
    if (gameId != null) result = result.where((r) => r.gameId == gameId);
    if (jockeyId != null) result = result.where((r) => r.jockeyId == jockeyId);
    return result.toList();
  }

  static CompanyInfo getCompanyInfo() {
    return MockData.companyInfo ?? CompanyInfo(
      name: 'JasaJoki',
      tagline: 'Partner Gaming Terpercaya',
      description: 'Platform jasa joki game terpercaya.',
      email: 'hello@jasajoki.com',
      phone: '021-12345678',
    );
  }

  static int get totalCustomers {
    return MockData.users.where((u) => u.role == 'customer').length;
  }

  static int get totalOrdersCount => MockData.orders.length;

  static int get completedOrdersCount {
    return MockData.orders.where((o) => o.status == 'completed').length;
  }

  static int get pendingOrdersCount {
    return MockData.orders.where((o) => o.status == 'pending').length;
  }

  static double get totalRevenue {
    return MockData.orders
        .where((o) => o.status == 'completed')
        .fold(0.0, (sum, o) => sum + o.total);
  }

  static double get avgRating {
    if (MockData.reviews.isEmpty) return 0.0;
    final total =
        MockData.reviews.fold(0, (int sum, r) => sum + r.rating);
    return total / MockData.reviews.length;
  }
}
