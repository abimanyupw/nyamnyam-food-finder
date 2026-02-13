import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dicoding_restaurant_app/provider/restaurant_provider.dart';
import 'package:dicoding_restaurant_app/provider/restaurant_state.dart';
import 'package:dicoding_restaurant_app/widgets/restaurant_card.dart';
import 'package:dicoding_restaurant_app/screen/restaurant_search_screen.dart';

class RestaurantListScreen extends StatelessWidget {
  const RestaurantListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Future.microtask(() {
      final provider = context.read<RestaurantProvider>();
      if (provider.state is! RestaurantLoadedState) {
        provider.fetchRestaurants();
      }
    });

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Consumer<RestaurantProvider>(
        builder: (context, provider, _) {
          final state = provider.state;

          return CustomScrollView(
            slivers: [
              // --- APPBAR DENGAN TULISAN RESTAURANT LIST ---
              SliverAppBar(
                floating: true,
                pinned: true,
                backgroundColor: Colors.orange,
                elevation: 0,
                surfaceTintColor: Colors.transparent,
                title: const Text(
                  'Restaurant List',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: IconButton(
                      icon: const Icon(Icons.search_rounded),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const RestaurantSearchScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),

              // --- SAPAAN BESAR DI BODY ---
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
                  child: Text(
                    'Hungry Today?',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
              ),

              // --- LOGIKA STATE ---
              if (state is RestaurantLoadingState)
                const SliverFillRemaining(
                  child: Center(
                    child: CircularProgressIndicator(color: Colors.orange),
                  ),
                )
              else if (state is RestaurantLoadedState)
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) =>
                          RestaurantCard(restaurant: state.restaurants[index]),
                      childCount: state.restaurants.length,
                    ),
                  ),
                )
              else if (state is RestaurantErrorState)
                _buildErrorState(state.message, provider, theme)
              else
                const SliverToBoxAdapter(child: SizedBox.shrink()),
            ],
          );
        },
      ),
    );
  }

  Widget _buildErrorState(
    String message,
    RestaurantProvider provider,
    ThemeData theme,
  ) {
    return SliverFillRemaining(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 60, color: Colors.redAccent),
            const SizedBox(height: 16),
            const Text("Gagal Memuat Data"),
            TextButton(
              onPressed: () => provider.fetchRestaurants(),
              child: const Text(
                "Coba Lagi",
                style: TextStyle(color: Colors.orange),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
