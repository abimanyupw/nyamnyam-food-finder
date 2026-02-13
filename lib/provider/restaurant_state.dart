import 'package:dicoding_restaurant_app/data/restaurant.dart';

sealed class RestaurantState {}

class RestaurantInitialState extends RestaurantState {}

class RestaurantLoadingState extends RestaurantState {}

class RestaurantLoadedState extends RestaurantState {
  final List<Restaurant> restaurants;
  RestaurantLoadedState(this.restaurants);
}

class RestaurantErrorState extends RestaurantState {
  final String message;
  RestaurantErrorState(this.message);
}
