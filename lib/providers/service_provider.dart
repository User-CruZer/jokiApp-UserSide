import 'package:flutter/foundation.dart';
import '../models/service.dart';
import '../services/data_service.dart';

class ServiceProvider extends ChangeNotifier {
  List<Service> _services = [];
  Service? _currentService;

  List<Service> get services => _services;
  Service? get currentService => _currentService;

  void loadServices({int? gameId, int? categoryId, bool? isFeatured}) {
    _services = DataService.getServices(
      gameId: gameId,
      categoryId: categoryId,
      isFeatured: isFeatured,
    );
    notifyListeners();
  }

  void loadServiceBySlug(String slug) {
    _currentService = DataService.getServiceBySlug(slug);
    notifyListeners();
  }

  void loadServiceById(int id) {
    _currentService = DataService.getServiceById(id);
    notifyListeners();
  }

  List<Service> getServicesByCategory(int categoryId) {
    return DataService.getServices(categoryId: categoryId);
  }
}
