import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../providers/theme_provider.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black87;

    return Drawer(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      child: Column(
        children: [
          // Header Section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 60, bottom: 30, left: 20, right: 20),
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 35, color: AppColors.primary),
                ),
                const SizedBox(width: 15),
                
                // YAHAN EXPANDED LAGAYA HAI OVERFLOW FIX KARNE KE LIYE
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Sadaan Qureshi',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'qureshisadaan01@gmail.com',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: 13,
                        ),
                        maxLines: 1, // Ek line se aagay na jaye
                        overflow: TextOverflow.ellipsis, // Lamba ho toh ... laga de
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 20),

          // Menu Items
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildDrawerItem(Icons.home_outlined, 'Home', textColor),
                _buildDrawerItem(Icons.map_outlined, 'Map', textColor),
                _buildDrawerItem(Icons.favorite_border, 'Favorites', textColor),
                _buildDrawerItem(Icons.download_outlined, 'Downloaded', textColor),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Divider(),
                ),
                _buildDrawerItem(Icons.settings_outlined, 'Settings', textColor),
                _buildDrawerItem(Icons.help_outline, 'Help & Support', textColor),
                _buildDrawerItem(Icons.info_outline, 'About Us', textColor),
              ],
            ),
          ),

          // Dark Mode Toggle
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(isDark ? Icons.light_mode : Icons.dark_mode, color: textColor),
                    const SizedBox(width: 15),
                    Text(
                      'Dark Mode',
                      style: TextStyle(fontSize: 16, color: textColor),
                    ),
                  ],
                ),
                Switch(
                  value: themeProvider.themeMode == ThemeMode.dark,
                  activeThumbColor: AppColors.primary,
                  onChanged: (value) {
                    themeProvider.toggleTheme();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, Color color) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(
        title,
        style: TextStyle(fontSize: 16, color: color, fontWeight: FontWeight.w500),
      ),
      onTap: () {},
    );
  }
}