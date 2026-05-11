import 'package:flutter/material.dart';

import '../data/api/api_service.dart';
import '../data/models/restaurant_detail.dart';
import '../utils/result_state.dart';

class DetailProvider extends ChangeNotifier {
  final ApiService apiService;

  DetailProvider({required this.apiService});

  ResultState<RestaurantDetail> _state = InitialState<RestaurantDetail>();
  ResultState<RestaurantDetail> get state => _state;

  Future<void> fetchDetail(String id) async {
    _state = LoadingState<RestaurantDetail>();
    notifyListeners();
    try {
      final result = await apiService.getDetail(id);
      _state = LoadedState<RestaurantDetail>(result);
    } catch (e) {
      _state = ErrorState<RestaurantDetail>(
        'Gagal memuat detail. Periksa koneksi internet Anda.',
      );
    }
    notifyListeners();
  }

  Future<bool> postReview(String id, String name, String review) async {
    try {
      await apiService.postReview(id, name, review);
      await fetchDetail(id);
      return true;
    } catch (e) {
      return false;
    }
  }
}
