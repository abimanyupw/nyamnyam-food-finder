import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:dicoding_restaurant_app/data/restaurant.dart';
import 'package:dicoding_restaurant_app/data/restaurant_detail_model.dart';
import 'package:dicoding_restaurant_app/static/api_endpoints.dart';

class ApiService {
  // 1. Ambil Daftar Restoran (Wajib)
  Future<RestaurantResponse> getList() async {
    final response = await http.get(Uri.parse(ApiEndpoints.list));
    if (response.statusCode == 200) {
      return RestaurantResponse.fromJson(json.decode(response.body));
    } else {
      throw Exception('Gagal memuat daftar restoran');
    }
  }

  // 2. Ambil Detail Restoran
  // Perbaikan: Pastikan RestaurantDetailResponse di sini menggunakan model yang sudah ada address/menus
  Future<RestaurantDetailResponse> getDetail(String id) async {
    final response = await http.get(Uri.parse(ApiEndpoints.detail + id));
    if (response.statusCode == 200) {
      return RestaurantDetailResponse.fromJson(json.decode(response.body));
    } else {
      throw Exception('Gagal memuat detail restoran');
    }
  }

  // 3. Cari Restoran (Opsional - Untuk Rating 5)
  Future<RestaurantResponse> searchRestaurants(String query) async {
    final response = await http.get(Uri.parse(ApiEndpoints.search + query));
    if (response.statusCode == 200) {
      return RestaurantResponse.fromJson(json.decode(response.body));
    } else {
      throw Exception('Gagal mencari restoran');
    }
  }
}
