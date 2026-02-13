import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dicoding_restaurant_app/provider/restaurant_detail_provider.dart';
import 'package:dicoding_restaurant_app/provider/database_provider.dart';

class RestaurantDetailScreen extends StatelessWidget {
  final String id;

  const RestaurantDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    Future.microtask(() {
      if (!context.mounted) return;
      context.read<RestaurantDetailProvider>().fetchDetail(id);
    });

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      floatingActionButton: _buildFab(colorScheme),
      body: Consumer<RestaurantDetailProvider>(
        builder: (context, provider, _) {
          final state = provider.state;

          if (state is DetailLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFFFF7675)),
            );
          }

          if (state is DetailError) {
            return _buildErrorState(state.message, provider, id);
          }

          if (state is DetailLoaded) {
            final r = state.restaurant;
            return CustomScrollView(
              slivers: [
                // AppBar Premium dengan Hero Image
                SliverAppBar(
                  expandedHeight: 350,
                  pinned: true,
                  elevation: 0,
                  stretch: true,
                  leading: _buildBackButton(context, isDark),
                  backgroundColor: theme.scaffoldBackgroundColor,
                  flexibleSpace: FlexibleSpaceBar(
                    stretchModes: const [StretchMode.zoomBackground],
                    background: Hero(
                      tag: r.id,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.network(
                            'https://restaurant-api.dicoding.dev/images/large/${r.pictureId}',
                            fit: BoxFit.cover,
                          ),
                          // Gradient overlay agar teks judul terbaca
                          const DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.black26,
                                  Colors.transparent,
                                  Colors.black87,
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Content Section
                SliverToBoxAdapter(
                  child: Container(
                    transform: Matrix4.translationValues(0, -30, 0),
                    decoration: BoxDecoration(
                      color: theme.scaffoldBackgroundColor,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(32),
                      ),
                    ),
                    padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title & Info Chips
                        Text(
                          r.name,
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w900,
                            color: colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            _buildInfoChip(
                              Icons.star_rounded,
                              r.rating.toString(),
                              Colors.amber,
                            ),
                            const SizedBox(width: 8),
                            _buildInfoChip(
                              Icons.location_on_rounded,
                              r.city,
                              const Color(0xFFFF7675),
                            ),
                          ],
                        ),

                        const SizedBox(height: 24),
                        const Text(
                          "Description",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          r.description,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            height: 1.6,
                            color: colorScheme.onSurface.withOpacity(0.7),
                          ),
                        ),

                        const SizedBox(height: 32),
                        _buildMenuSection(
                          "Foods",
                          r.menus?.foods ?? [],
                          Icons.restaurant_rounded,
                        ),
                        const SizedBox(height: 24),
                        _buildMenuSection(
                          "Drinks",
                          r.menus?.drinks ?? [],
                          Icons.local_drink_rounded,
                        ),

                        const SizedBox(height: 100), // Spasi untuk FAB
                      ],
                    ),
                  ),
                ),
              ],
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildBackButton(BuildContext context, bool isDark) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: CircleAvatar(
        backgroundColor: isDark ? Colors.black54 : Colors.white70,
        child: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 18,
            color: isDark ? Colors.white : Colors.black,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuSection(String title, List items, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 120,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            itemBuilder: (context, index) {
              return Container(
                width: 140,
                margin: const EdgeInsets.only(right: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? const Color(0xFF1E1E1E)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withOpacity(0.05)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(icon, color: const Color(0xFFFF7675), size: 28),
                    const SizedBox(height: 12),
                    Text(
                      items[index].name,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFab(ColorScheme colorScheme) {
    return Consumer<RestaurantDetailProvider>(
      builder: (context, detailProvider, _) {
        final state = detailProvider.state;
        if (state is DetailLoaded) {
          final r = state.restaurant;
          return Consumer<DatabaseProvider>(
            builder: (context, dbProvider, _) {
              final isFavorited = dbProvider.isFavorited(r.id);
              return FloatingActionButton.extended(
                backgroundColor: isFavorited
                    ? const Color(0xFFFF7675)
                    : colorScheme.primaryContainer,
                onPressed: () {
                  if (isFavorited) {
                    dbProvider.removeFavorite(r.id);
                  } else {
                    dbProvider.addFavorite(r);
                  }
                },
                label: Text(
                  isFavorited ? "Saved" : "Save to Favorites",
                  style: TextStyle(
                    color: isFavorited
                        ? Colors.white
                        : colorScheme.onPrimaryContainer,
                  ),
                ),
                icon: Icon(
                  isFavorited
                      ? Icons.favorite_rounded
                      : Icons.favorite_outline_rounded,
                  color: isFavorited ? Colors.white : Colors.red,
                ),
              );
            },
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildErrorState(
    String msg,
    RestaurantDetailProvider provider,
    String id,
  ) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.wifi_off_rounded, size: 80, color: Colors.grey),
          const SizedBox(height: 16),
          Text(msg),
          TextButton(
            onPressed: () => provider.fetchDetail(id),
            child: const Text("Retry"),
          ),
        ],
      ),
    );
  }
}
