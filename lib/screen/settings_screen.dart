import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dicoding_restaurant_app/provider/preferences/preferences_provider.dart';
import 'package:dicoding_restaurant_app/provider/scheduling_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    const primaryCoral = Color(0xFFFF7675);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'Settings',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 24),
        ),
        backgroundColor: Colors.orange,
        elevation: 0,
        centerTitle: false,
      ),
      body: Consumer<PreferencesProvider>(
        builder: (context, provider, _) {
          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            children: [
              // --- KATEGORI: APPEARANCE ---
              _buildSectionTitle(theme, "Appearance"),
              _buildSettingContainer(
                theme,
                child: SwitchListTile(
                  secondary: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.dark_mode_rounded,
                      color: Colors.blue,
                    ),
                  ),
                  title: const Text(
                    'Dark Theme',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: const Text('Adjust the look of the app'),
                  activeColor: primaryCoral,
                  value: provider.isDarkTheme,
                  onChanged: (v) => provider.enableDarkTheme(v),
                ),
              ),

              const SizedBox(height: 24),

              // --- KATEGORI: NOTIFICATIONS ---
              _buildSectionTitle(theme, "Notifications"),
              _buildSettingContainer(
                theme,
                child: SwitchListTile(
                  secondary: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.orange.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.notifications_active_rounded,
                      color: Colors.orange,
                    ),
                  ),
                  title: const Text(
                    'Daily Reminder',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: const Text('Recommendation at 11:00 AM'),
                  activeColor: primaryCoral,
                  value: provider.isDailyReminderActive,
                  onChanged: (v) {
                    context.read<SchedulingProvider>().scheduledRestaurant(v);
                    provider.enableDailyReminder(v);
                  },
                ),
              ),

              const SizedBox(height: 32),

              // --- INFORMASI TAMBAHAN (FOOTER) ---
              Center(
                child: Column(
                  children: [
                    Text(
                      'Restaurant App v1.0.0',
                      style: TextStyle(
                        color: theme.colorScheme.onSurface.withOpacity(0.3),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Made with ❤️ by Abimanyu',
                      style: TextStyle(
                        color: theme.colorScheme.onSurface.withOpacity(0.3),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 120), // Spasi agar tidak tertutup Navbar
            ],
          );
        },
      ),
    );
  }

  // Widget untuk Judul Kategori
  Widget _buildSectionTitle(ThemeData theme, String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 12),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
          color: theme.colorScheme.onSurface.withOpacity(0.5),
        ),
      ),
    );
  }

  // Widget Container untuk membungkus List Tile agar punya border radius & shadow
  Widget _buildSettingContainer(ThemeData theme, {required Widget child}) {
    final isDark = theme.brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark
              ? Colors.white.withOpacity(0.05)
              : Colors.black.withOpacity(0.05),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.05),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}
