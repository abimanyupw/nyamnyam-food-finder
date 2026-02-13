import 'package:flutter/material.dart';
import 'package:dicoding_restaurant_app/data/api_service.dart';
import 'package:dicoding_restaurant_app/data/restaurant.dart';

// State khusus Detail (Satu Restoran)
sealed class DetailState {}

class DetailLoading extends DetailState {}

class DetailLoaded extends DetailState {
  final Restaurant restaurant;
  DetailLoaded(this.restaurant);
}

class DetailError extends DetailState {
  final String message;
  DetailError(this.message);
}

class RestaurantDetailProvider extends ChangeNotifier {
  final ApiService apiService;
  RestaurantDetailProvider({required this.apiService});

  DetailState _state = DetailLoading();
  DetailState get state => _state;

  Future<void> fetchDetail(String id) async {
    try {
      _state = DetailLoading();
      notifyListeners(); // Kunci agar indikator loading muncul

      final result = await apiService.getDetail(id);

      if (result.error) {
        _state = DetailError(result.message);
      } else {
        _state = DetailLoaded(result.restaurant);
      }
    } catch (e) {
      _state = DetailError("Koneksi gagal. Silakan coba lagi.");
    } finally {
      notifyListeners();
    }
  }
}
