import 'package:flutter/foundation.dart';

import '../data/db/database_helper.dart';
import '../data/models/restaurant.dart';
import '../utils/result_state.dart';

class DatabaseProvider extends ChangeNotifier {
  final DatabaseHelper databaseHelper;

  DatabaseProvider({required this.databaseHelper}) {
    getFavorites();
  }

  ResultState<List<Restaurant>> _state = InitialState<List<Restaurant>>();
  ResultState<List<Restaurant>> get state => _state;

  Future<void> getFavorites() async {
    if (_state is InitialState) {
      _state = LoadingState<List<Restaurant>>();
      notifyListeners();
    }

    try {
      final favorites = await databaseHelper.getFavorites();
      _state = LoadedState<List<Restaurant>>(favorites);
      notifyListeners();
    } catch (e) {
      _state = ErrorState<List<Restaurant>>('Gagal memuat data favorit: $e');
      notifyListeners();
    }
  }

  void addFavorite(Restaurant restaurant) async {
    try {
      await databaseHelper.insertFavorite(restaurant);
      getFavorites();
    } catch (e) {
      debugPrint('Gagal menambah favorit: $e');
    }
  }

  Future<bool> isFavorited(String id) async {
    final favoritedRestaurant = await databaseHelper.getFavoriteById(id);
    return favoritedRestaurant != null;
  }

  void removeFavorite(String id) async {
    try {
      await databaseHelper.removeFavorite(id);
      getFavorites();
    } catch (e) {
      debugPrint('Gagal menghapus favorit: $e');
    }
  }
}
