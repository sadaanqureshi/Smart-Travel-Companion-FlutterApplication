import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../providers/place_provider.dart';
import '../widgets/place_card.dart';
import '../widgets/app_drawer.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final placeProvider = context.watch<PlaceProvider>();
    
    // Provider se sirf woh places nikal rahe hain jo favorite hain
    final favoritePlaces = placeProvider.places.where((place) => place.isFavorite).toList();

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final topBarColor = isDark ? Colors.white : AppColors.darkBackground;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      drawer: const AppDrawer(), // Is screen par bhi drawer de diya
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(Icons.menu, color: topBarColor),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
        title: Text(
          'My Favorites',
          style: TextStyle(
            color: topBarColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      // Agar favorites khali hai toh Empty State dikhao, warna list dikhao
      body: favoritePlaces.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              itemCount: favoritePlaces.length,
              itemBuilder: (context, index) {
                return PlaceCard(place: favoritePlaces[index]);
              },
            ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 20),
          const Text(
            'No favorites yet',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Tap the heart icon on a place\nto save it here.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}