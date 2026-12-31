import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/heritage_object.dart';
import '../preferences.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  // Load favorite object IDs from local storage
  late List<String> _favoriteIds;

  // Load the heritage objects (sample data)
  final List<HeritageObject> _allObjects = const [
    HeritageObject.fromAsset(
      id: '1',
      name: 'Ancient Egyptian Statue',
      category: 'Archaeology',
      origin: 'Ancient Egypt',
      historicalPeriod: 'New Kingdom',
      material: 'Limestone',
      location: 'Louvre Museum, Paris',
      imagePath: 'assets/images/egyptian_statue.png',
      description:
          'A limestone statue of a pharaoh from the 18th dynasty, representing the height of Egyptian artistry.',
    ),
    HeritageObject.fromAsset(
      id: '2',
      name: 'Roman Mosaic',
      category: 'Mosaic',
      origin: 'Roman Empire',
      historicalPeriod: 'Imperial Roman',
      material: 'Tile and Stone',
      location: 'Capitol Museum, Rome',
      imagePath: 'assets/images/roman_mosaic.png',
      description:
          'Intricate mosaic floor depicting scenes from daily life and mythology in ancient Rome.',
    ),
    HeritageObject.fromAsset(
      id: '3',
      name: 'Viking Sword',
      category: 'Historical Weapons',
      origin: 'Viking culture',
      historicalPeriod: 'Viking Age',
      material: 'Iron and Steel',
      location: 'Historical Museum, Oslo',
      imagePath: 'assets/images/viking_sword.png',
      description:
          'A beautifully forged Viking double-edged sword, symbolizing the martial culture of the Norse.',
    ),
    HeritageObject.fromAsset(
      id: '4',
      name: 'Chinese Porcelain',
      category: 'Pottery',
      origin: 'Ming Dynasty',
      historicalPeriod: 'Ming Dynasty',
      material: 'Porcelain',
      location: 'British Museum, London',
      imagePath: 'assets/images/chinese_porcelain.png',
      description:
          'Delicate porcelain vase with hand-painted dragon motifs, showcasing Ming craftsmanship.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  /// Load favorite IDs from shared preferences
  Future<void> _loadFavorites() async {
    _favoriteIds = await Preferences.loadFavorites();
    setState(() {});
  }

  /// Check if an object is in favorites
  bool _isFavorite(HeritageObject object) {
    return _favoriteIds.contains(object.id);
  }

  /// Toggle favorite status for an object
  Future<void> _toggleFavorite(HeritageObject object) async {
    final isCurrentlyFavorite = _isFavorite(object);
    if (isCurrentlyFavorite) {
      await Preferences.removeFavorite(object.id);
    } else {
      await Preferences.addFavorite(object.id);
    }
    _loadFavorites(); // Refresh the list
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    // Get the list of favorite objects
    final favoriteObjects = _allObjects.where(_isFavorite).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Favorites ($_favoriteIds.length)',
          style: TextStyle(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: colorScheme.onSurface,
      ),
      body: _favoriteIds.isEmpty
          ? _buildEmptyState(colorScheme)
          : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: favoriteObjects.length,
              itemBuilder: (context, index) {
                final object = favoriteObjects[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: FutureBuilder<bool>(
                      future: Preferences.isFavorite(object.id),
                      builder: (context, snapshot) {
                        final isFavorite = snapshot.data ?? false;
                        return Icon(
                          isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: isFavorite
                              ? Color(0xFF6A1B9A)
                              : colorScheme.onSurfaceVariant,
                          size: 56,
                        );
                      },
                    ),
                    title: Text(
                      object.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    onTap: () {
                      // Navigate to detail screen
                      // Navigator.push(context,
                      //     MaterialPageRoute(builder: (_) => ObjectDetailScreen(object: object)));
                    },
                  ),
                );
              },
            ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildEmptyState(ColorScheme colorScheme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: 80,
            color: colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: 16),
          Text(
            'No favorites yet',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w500,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tap the heart icon on any object to add it to your favorites',
            style: TextStyle(
              fontSize: 16,
              color: colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  NavigationBar _buildBottomNav(BuildContext context) {
    return NavigationBar(
      selectedIndex: 0,
      onDestinationSelected: (int index) {},
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.arrow_back),
          selectedIcon: Icon(Icons.arrow_back),
          label: 'Back',
        ),
      ],
    );
  }
}