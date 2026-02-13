import 'package:flutter_test/flutter_test.dart';
import 'package:dicoding_restaurant_app/data/api_service.dart';
import 'package:dicoding_restaurant_app/data/restaurant.dart';
import 'package:dicoding_restaurant_app/data/restaurant_detail_model.dart';
import 'package:dicoding_restaurant_app/provider/restaurant_provider.dart';
import 'package:dicoding_restaurant_app/provider/restaurant_detail_provider.dart';
import 'package:dicoding_restaurant_app/provider/restaurant_state.dart';

// --- MOCK API SERVICE ---
class MockApiService extends ApiService {
  @override
  Future<RestaurantResponse> getList() async {
    return RestaurantResponse(
      error: false,
      message: "success",
      restaurants: [
        Restaurant(
          id: "1",
          name: "Test",
          description: "Desc",
          pictureId: "1",
          city: "City",
          rating: 4.0,
        ),
      ],
    );
  }

  @override
  Future<RestaurantDetailResponse> getDetail(String id) async {
    return RestaurantDetailResponse(
      error: false,
      message: "success",
      restaurant: Restaurant(
        id: "1",
        name: "Test",
        description: "Desc",
        pictureId: "1",
        city: "City",
        rating: 4.0,
      ),
    );
  }
}

void main() {
  group('Restaurant App Testing', () {
    // TEST 1: Validasi Model JSON
    test('Harus memvalidasi model Restoran dari JSON', () {
      final json = {
        "id": "1",
        "name": "Test",
        "description": "Desc",
        "pictureId": "1",
        "city": "City",
        "rating": 4.0,
      };
      final result = Restaurant.fromJson(json);
      expect(result.name, "Test");
    });

    // TEST 2: Provider List (Memperbaiki error undefined getter 'restaurants')
    test(
      'Harus merubah state menjadi RestaurantLoadedState saat ambil list berhasil',
      () async {
        final provider = RestaurantProvider(apiService: MockApiService());

        await provider.fetchRestaurants();

        // Perbaikan: Cek apakah state-nya adalah RestaurantLoadedState
        expect(provider.state is RestaurantLoadedState, true);
      },
    );

    // TEST 3: Provider Detail (Kriteria Reviewer: Minimal 3 Pengujian)
    test(
      'Harus merubah state detail menjadi DetailLoaded saat ambil detail berhasil',
      () async {
        final provider = RestaurantDetailProvider(apiService: MockApiService());

        await provider.fetchDetail("1");

        // Pastikan nama state ini (DetailLoaded) sesuai dengan di provider detail kamu
        expect(provider.state is DetailLoaded, true);
      },
    );
  });
}
