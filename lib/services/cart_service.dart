import 'package:uuid/uuid.dart';
import '../models/cart_item.dart';
import '../models/game.dart';
import '../core/constants/constants.dart';
import '../core/utils/helpers.dart';
import 'mock_data.dart';
import 'data_service.dart';

class CartService {
  static const _uuid = Uuid();

  List<CartItem> get items => List.unmodifiable(MockData.cartItems);

  int get count => MockData.cartItems.length;

  bool get isEmpty => MockData.cartItems.isEmpty;

  bool get isNotEmpty => MockData.cartItems.isNotEmpty;

  void add(int serviceId) {
    final service = DataService.getServiceById(serviceId);
    if (service == null) return;
    if (!service.isActive) return;

    if (MockData.cartItems.isNotEmpty &&
        MockData.cartItems.first.gameId != service.gameId) {
      throw Exception(
          'Cart hanya bisa berisi layanan dari satu game yang sama');
    }

    final exists =
        MockData.cartItems.any((item) => item.serviceId == serviceId);
    if (exists) return;

    MockData.cartItems.add(CartItem(
      id: _uuid.v4(),
      serviceId: serviceId,
      gameId: service.gameId,
    ));
  }

  void remove(String itemId) {
    MockData.cartItems.removeWhere((item) => item.id == itemId);
  }

  void update(String itemId, {int? jockeyId, String? notes}) {
    final index = MockData.cartItems.indexWhere((item) => item.id == itemId);
    if (index != -1) {
      MockData.cartItems[index] = MockData.cartItems[index].copyWith(
        jockeyId: jockeyId,
        notes: notes,
      );
    }
  }

  void clear() {
    MockData.cartItems.clear();
  }

  double get total {
    double sum = 0;
    for (final item in MockData.cartItems) {
      final service = DataService.getServiceById(item.serviceId);
      if (service != null) {
        sum += service.discountedPrice;
      }
    }
    return sum;
  }

  double get totalFee => total * AppConstants.feePercentage;

  double get grandTotal => total + totalFee;

  Map<Game, List<Map<String, dynamic>>> getItemsByGame() {
    final grouped = <Game, List<Map<String, dynamic>>>{};
    for (final item in MockData.cartItems) {
      final service = DataService.getServiceById(item.serviceId);
      if (service == null) continue;
      final game = DataService.getGameById(service.gameId);
      if (game == null) continue;

      grouped.putIfAbsent(game, () => []);
      grouped[game]!.add({
        'cartItem': item,
        'service': service,
        'formattedPrice': Helpers.formatCurrency(service.discountedPrice),
        'formattedFee': Helpers.formatCurrency(service.discountedPrice * AppConstants.feePercentage),
      });
    }
    return grouped;
  }

  List<Map<String, dynamic>> getItemsWithDetails() {
    final details = <Map<String, dynamic>>[];
    for (final item in MockData.cartItems) {
      final service = DataService.getServiceById(item.serviceId);
      if (service == null) continue;
      final game = DataService.getGameById(service.gameId);
      if (game == null) continue;

      details.add({
        'cartItem': item,
        'service': service,
        'game': game,
        'formattedPrice': Helpers.formatCurrency(service.discountedPrice),
        'formattedFee': Helpers.formatCurrency(
            service.discountedPrice * AppConstants.feePercentage),
      });
    }
    return details;
  }
}
