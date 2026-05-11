import 'package:flutter/material.dart';

import '../data/api/api_service.dart';
import '../data/models/restaurant.dart';
import '../utils/result_state.dart';

class RestaurantProvider extends ChangeNotifier {
  final ApiService apiService;

  RestaurantProvider({required this.apiService}) {
    fetchRestaurants();
  }

  ResultState<List<Restaurant>> _state = InitialState();
  ResultState<List<Restaurant>> get state => _state;

  Future<void> fetchRestaurants() async {
    _state = LoadingState();
    notifyListeners();
    try {
      final result = await apiService.getList();
      if (result.isEmpty) {
        _state = ErrorState('Tidak ada data restoran.');
      } else {
        _state = LoadedState(result);
      }
    } catch (e) {
      _state = ErrorState('Gagal memuat data. Periksa koneksi internet Anda.');
    }
    notifyListeners();
  }

  Future<void> searchRestaurants(String query) async {
    if (query.isEmpty) {
      return fetchRestaurants();
    }
    _state = LoadingState();
    notifyListeners();
    try {
      final result = await apiService.searchRestaurants(query);
      if (result.isEmpty) {
        _state = ErrorState('Restoran tidak ditemukan.');
      } else {
        _state = LoadedState(result);
      }
    } catch (e) {
      _state = ErrorState('Gagal mencari data. Periksa koneksi internet Anda.');
    }
    notifyListeners();
  }
}
