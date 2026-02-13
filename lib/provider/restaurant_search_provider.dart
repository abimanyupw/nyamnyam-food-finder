import 'package:flutter/material.dart';
import 'package:dicoding_restaurant_app/data/api_service.dart';
import 'package:dicoding_restaurant_app/provider/restaurant_state.dart';

class RestaurantSearchProvider extends ChangeNotifier {
  final ApiService apiService;
  RestaurantSearchProvider({required this.apiService});

  RestaurantState _state = RestaurantInitialState();
  RestaurantState get state => _state;

  Future<void> search(String query) async {
    if (query.isEmpty) {
      _state = RestaurantInitialState();
      notifyListeners();
      return;
    }

    try {
      _state = RestaurantLoadingState();
      notifyListeners();

      final result = await apiService.searchRestaurants(query);
      if (result.restaurants.isEmpty) {
        _state = RestaurantErrorState("Restoran tidak ditemukan");
      } else {
        _state = RestaurantLoadedState(result.restaurants);
      }
    } catch (e) {
      _state = RestaurantErrorState("Periksa koneksi internet Anda");
    } finally {
      notifyListeners();
    }
  }
}
