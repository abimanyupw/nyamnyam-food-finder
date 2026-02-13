import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dicoding_restaurant_app/provider/restaurant_search_provider.dart';
import 'package:dicoding_restaurant_app/provider/restaurant_state.dart';
import 'package:dicoding_restaurant_app/screen/restaurant_detail_screen.dart';
import 'package:dicoding_restaurant_app/static/api_endpoints.dart';

class RestaurantSearchScreen extends StatelessWidget {
  const RestaurantSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search Restaurant')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              autofocus: true,
              decoration: InputDecoration(
                hintText: 'Search name or menu...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (query) {
                // Memberikan respon pencarian instan
                if (query.isNotEmpty) {
                  context.read<RestaurantSearchProvider>().search(query);
                }
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Consumer<RestaurantSearchProvider>(
                builder: (context, provider, _) {
                  return switch (provider.state) {
                    // 1. Awal dibuka
                    RestaurantInitialState() => const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.search, size: 64, color: Colors.grey),
                          Text("Find your favorite restaurants!"),
                        ],
                      ),
                    ),

                    // 2. Sedang Loading
                    RestaurantLoadingState() => const Center(
                      child: CircularProgressIndicator(),
                    ),

                    // 3. Data Berhasil Dimuat (Termasuk cek list kosong)
                    RestaurantLoadedState(restaurants: final list) =>
                      list.isEmpty
                          ? const Center(child: Text("Restaurant not found"))
                          : ListView.builder(
                              itemCount: list.length,
                              itemBuilder: (context, index) {
                                final r = list[index];
                                return ListTile(
                                  leading: Hero(
                                    tag: r.id,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.network(
                                        '${ApiEndpoints.imageUrl}${r.pictureId}',
                                        width: 50,
                                        height: 50,
                                        fit: BoxFit.cover,
                                        errorBuilder: (ctx, err, stack) =>
                                            const Icon(Icons.broken_image),
                                      ),
                                    ),
                                  ),
                                  title: Text(r.name),
                                  subtitle: Text(r.city),
                                  onTap: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          RestaurantDetailScreen(id: r.id),
                                    ),
                                  ),
                                );
                              },
                            ),

                    // 4. Terjadi Error (Misal: No Internet)
                    RestaurantErrorState(message: final msg) => Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.warning,
                            size: 48,
                            color: Colors.grey,
                          ),
                          const SizedBox(height: 8),
                          Text(msg),
                        ],
                      ),
                    ),

                    // Default case untuk keamanan kompiler
                    _ => const SizedBox.shrink(),
                  };
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
