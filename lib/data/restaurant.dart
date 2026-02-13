class Restaurant {
  final String id;
  final String name;
  final String description;
  final String pictureId;
  final String city;
  final double rating;
  // Tambahkan dua field ini agar Detail Screen tidak merah
  final String? address;
  final Menus? menus;

  Restaurant({
    required this.id,
    required this.name,
    required this.description,
    required this.pictureId,
    required this.city,
    required this.rating,
    this.address,
    this.menus,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) => Restaurant(
    id: json['id'],
    name: json['name'],
    description: json['description'],
    pictureId: json['pictureId'],
    city: json['city'],
    rating: json['rating'].toDouble(),
    // Mapping tambahan untuk data detail
    address: json['address'],
    menus: json['menus'] != null ? Menus.fromJson(json['menus']) : null,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "description": description,
    "pictureId": pictureId,
    "city": city,
    "rating": rating,
  };
}

// Tambahkan class Menus, Category, dan Response di bawahnya
class Menus {
  final List<Category> foods;
  final List<Category> drinks;

  Menus({required this.foods, required this.drinks});

  factory Menus.fromJson(Map<String, dynamic> json) => Menus(
    foods: List<Category>.from(json['foods'].map((x) => Category.fromJson(x))),
    drinks: List<Category>.from(
      json['drinks'].map((x) => Category.fromJson(x)),
    ),
  );
}

class Category {
  final String name;
  Category({required this.name});
  factory Category.fromJson(Map<String, dynamic> json) =>
      Category(name: json['name']);
}

class RestaurantResponse {
  final bool error;
  final String message;
  final List<Restaurant> restaurants;

  RestaurantResponse({
    required this.error,
    required this.message,
    required this.restaurants,
  });

  factory RestaurantResponse.fromJson(Map<String, dynamic> json) =>
      RestaurantResponse(
        error: json['error'],
        message: json['message'] ?? '',
        restaurants: List<Restaurant>.from(
          (json['restaurants'] ?? []).map((x) => Restaurant.fromJson(x)),
        ),
      );
}
