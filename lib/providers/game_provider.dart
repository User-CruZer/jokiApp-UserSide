import 'package:flutter/foundation.dart';
import '../models/game.dart';
import '../models/service_category.dart';
import '../services/data_service.dart';

class GameProvider extends ChangeNotifier {
  List<Game> _games = [];
  List<ServiceCategory> _categories = [];

  List<Game> get games => _games;
  List<ServiceCategory> get categories => _categories;

  void loadGames() {
    _games = DataService.getActiveGames();
    notifyListeners();
  }

  void loadCategories({int? gameId}) {
    _categories = DataService.getServiceCategories(gameId: gameId);
    notifyListeners();
  }

  Game? getGameById(int id) => DataService.getGameById(id);
  Game? getGameBySlug(String slug) => DataService.getGameBySlug(slug);
}
