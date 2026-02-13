import 'package:flutter/material.dart';
import 'package:dicoding_restaurant_app/data/db/database_helper.dart';
import 'package:dicoding_restaurant_app/data/restaurant.dart';

class DatabaseProvider extends ChangeNotifier {
  final DatabaseHelper databaseHelper;

  DatabaseProvider({required this.databaseHelper}) {
    _getFavorites();
  }

  List<Restaurant> _favorites = [];
  List<Restaurant> get favorites => _favorites;

  // Fungsi sinkron untuk cek favorit di UI Detail
  bool isFavorited(String id) {
    return _favorites.any((r) => r.id == id);
  }

  Future<void> _getFavorites() async {
    _favorites = await databaseHelper.getFavorites();
    notifyListeners();
  }

  Future<void> addFavorite(Restaurant r) async {
    await databaseHelper.insertFavorite(r);
    await _getFavorites();
  }

  Future<void> removeFavorite(String id) async {
    await databaseHelper.removeFavorite(id);
    await _getFavorites();
  }
}
