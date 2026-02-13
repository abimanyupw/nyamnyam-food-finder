import 'package:flutter/material.dart';
import 'package:dicoding_restaurant_app/data/api_service.dart';
import 'package:dicoding_restaurant_app/provider/restaurant_state.dart';

class RestaurantProvider extends ChangeNotifier {
  final ApiService apiService;

  RestaurantProvider({required this.apiService}) {
    fetchRestaurants();
  }

  RestaurantState _state = RestaurantInitialState();
  RestaurantState get state => _state;

  Future<void> fetchRestaurants() async {
    try {
      _state = RestaurantLoadingState();
      notifyListeners();

      final result = await apiService.getList();
      if (result.restaurants.isEmpty) {
        _state = RestaurantErrorState("Data tidak ditemukan");
      } else {
        _state = RestaurantLoadedState(result.restaurants);
      }
    } catch (e) {
      _state = RestaurantErrorState("Koneksi Internet Bermasalah");
    } finally {
      notifyListeners();
    }
  }
}
