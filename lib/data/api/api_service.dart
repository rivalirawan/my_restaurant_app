import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/restaurant.dart';
import '../models/restaurant_detail.dart';

class ApiService {
  static const baseUrl = 'https://restaurant-api.dicoding.dev';

  Future<List<Restaurant>> getList() async {
    final response = await http.get(Uri.parse('$baseUrl/list'));
    if (response.statusCode == 200) {
      return RestaurantResponse.fromJson(
        json.decode(response.body),
      ).restaurants;
    } else {
      throw Exception('Gagal memuat daftar restoran.');
    }
  }

  Future<RestaurantDetail> getDetail(String id) async {
    final response = await http.get(Uri.parse('$baseUrl/detail/$id'));
    if (response.statusCode == 200) {
      final jsonResponse = json.decode(response.body);
      return RestaurantDetail.fromJson(jsonResponse['restaurant']);
    } else {
      throw Exception('Gagal memuat detail restoran.');
    }
  }

  Future<List<Restaurant>> searchRestaurants(String query) async {
    final response = await http.get(Uri.parse('$baseUrl/search?q=$query'));
    if (response.statusCode == 200) {
      return RestaurantResponse.fromJson(
        json.decode(response.body),
      ).restaurants;
    } else {
      throw Exception('Gagal mencari restoran.');
    }
  }

  Future<void> postReview(String id, String name, String review) async {
    final response = await http.post(
      Uri.parse('$baseUrl/review'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'id': id, 'name': name, 'review': review}),
    );
    if (response.statusCode != 201 && response.statusCode != 200) {
      throw Exception('Gagal mengirim ulasan.');
    }
  }
}
