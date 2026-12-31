import 'package:flutter/material.dart';
import 'widgets/object_card.dart';
import '../models/heritage_object.dart';
import 'categories_screen.dart';
import 'favorites_screen.dart';
import 'historical_timeline_screen.dart';
import 'country_exploration_screen.dart';
import 'indian_heritage_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Index of the selected bottom navigation item
  int _selectedIndex = 0;

  // Sample heritage objects data (using fromAsset factory for local images)
  // All fields: id, name, category, origin, historicalPeriod, material, location, imagePath, description
  final List<HeritageObject> _objects = const [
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

  // Filter state
  String _selectedCategory = 'All';
  String _selectedHistoricalPeriod = 'All';
  String _selectedLocation = 'All';

  // Category labels for the filter chips
  // Added new heritage categories as requested
  static const List<String> _categoryLabels = [
    'All',
    'Sculptures',
    'Paintings',
    'Ancient Coins',
    'Monuments',
    'Pottery',
    'Jewellery',
    'Historical Weapons',
  ];

  // Historical period labels for filtering
  static const List<String> _historicalPeriodLabels = [
    'All',
    'New Kingdom',
    'Imperial Roman',
    'Viking Age',
    'Ming Dynasty',
  ];

  // Location/country labels for filtering
  static const List<String> _locationLabels = [
    'All',
    'Paris',
    'Rome',
    'Oslo',
    'London',
  ];

  /// Build the home screen body with welcome banner, categories, and object grid
  Widget _buildHomeBody(BuildContext context, ColorScheme colorScheme) {
    return CustomScrollView(
      slivers: [
        // Welcome banner sliver
        _buildWelcomeSliver(colorScheme),
        // Category filter chips sliver
        _buildCategorySliver(colorScheme),
        // Historical period filter chips sliver
        _buildHistoricalPeriodSliver(colorScheme),
        // Location/country filter chips sliver
        _buildLocationSliver(colorScheme),
        // Featured objects strip sliver
        _buildFeaturedSliver(colorScheme),
        // Full list of objects grid sliver (with active filters applied)
        _buildObjectsSliver(colorScheme),
      ],
    );
  }

  /// App bar shown when on Home section
  AppBar _buildHomeAppBar(ColorScheme colorScheme) {
    return AppBar(
      title: const Text(
        'Objora',
        style: TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 24,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.search),
          tooltip: 'Search',
          onPressed: () {
            // Navigate to search screen
          },
        ),
      ],
      backgroundColor: Colors.transparent,
      elevation: 0,
      foregroundColor: colorScheme.onSurface,
    );
  }

  /// Minimal app bar for other sections
  PreferredSizeWidget _buildOtherAppBar(String title, ColorScheme colorScheme) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(kToolbarHeight),
      child: Container(
        color: Colors.transparent,
        child: AppBar(
          title: Text(
            title,
            style: TextStyle(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: colorScheme.onSurface,
        ),
      ),
    );
  }

  /// Welcome banner sliver with gradient background
  Widget _buildWelcomeSliver(ColorScheme colorScheme) {
    return SliverToBoxAdapter(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24.0),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              colorScheme.primary.withOpacity(0.9),
              colorScheme.secondary.withOpacity(0.9),
            ],
          ),
          borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome to Objora!',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Discover heritage objects from around the world',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Explore Heritage'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: colorScheme.primary,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Category filter chips sliver
  Widget _buildCategorySliver(ColorScheme colorScheme) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Wrap(
          spacing: 8.0,
          runSpacing: 8.0,
          children: _categoryLabels.map((label) {
            final isSelected = label == 'All' || label == _selectedCategory;
            return FilterChip(
              label: Text(
                label,
                style: TextStyle(
                  color: isSelected ? colorScheme.primary : colorScheme.onSurface,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
              selected: isSelected,
              onSelected: (bool selected) {
                setState(() {
                  _selectedCategory = selected ? label : 'All';
                });
              },
              backgroundColor: colorScheme.surface,
              selectedColor: colorScheme.primary.withOpacity(0.1),
              checkmarkColor: colorScheme.primary,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            );
          }).toList(),
        ),
      ),
    );
  }

  /// Historical period filter chips sliver
  Widget _buildHistoricalPeriodSliver(ColorScheme colorScheme) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Wrap(
          spacing: 8.0,
          runSpacing: 8.0,
          children: _historicalPeriodLabels.map((label) {
            final isSelected = label == 'All' || label == _selectedHistoricalPeriod;
            return FilterChip(
              label: Text(
                label,
                style: TextStyle(
                  color: isSelected ? colorScheme.primary : colorScheme.onSurface,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
              selected: isSelected,
              onSelected: (bool selected) {
                setState(() {
                  _selectedHistoricalPeriod = selected ? label : 'All';
                });
              },
              backgroundColor: colorScheme.surface,
              selectedColor: colorScheme.primary.withOpacity(0.1),
              checkmarkColor: colorScheme.primary,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            );
          }).toList(),
        ),
      ),
    );
  }

  /// Location/country filter chips sliver
  Widget _buildLocationSliver(ColorScheme colorScheme) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Wrap(
          spacing: 8.0,
          runSpacing: 8.0,
          children: _locationLabels.map((label) {
            final isSelected = label == 'All' || label == _selectedLocation;
            return FilterChip(
              label: Text(
                label,
                style: TextStyle(
                  color: isSelected ? colorScheme.primary : colorScheme.onSurface,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
              selected: isSelected,
              onSelected: (bool selected) {
                setState(() {
                  _selectedLocation = selected ? label : 'All';
                });
              },
              backgroundColor: colorScheme.surface,
              selectedColor: colorScheme.primary.withOpacity(0.1),
              checkmarkColor: colorScheme.primary,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            );
          }).toList(),
        ),
      ),
    );
  }

  /// Featured objects strip (highlighted selection)
  Widget _buildFeaturedSliver(ColorScheme colorScheme) {
    // Select first 2 objects as "featured"
    final featured = _objects.take(2).toList();

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: featured.map((obj) {
              return Padding(
                padding: const EdgeInsets.only(right: 12.0),
                child: ObjectCard(object: obj),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  /// Full objects grid sliver with active filters applied
  Widget _buildObjectsSliver(ColorScheme colorScheme) {
    // Apply all active filters to the objects list
    final displayedObjects = _objects.where((obj) {
      // Category filter: match if 'All' selected or category matches
      final categoryMatch =
          _selectedCategory == 'All' || _mapCategory(obj.category) == _selectedCategory;

      // Historical period filter: match if 'All' selected or period matches
      final periodMatch =
          _selectedHistoricalPeriod == 'All' ||
              obj.historicalPeriod == _selectedHistoricalPeriod;

      // Location filter: match if 'All' selected or location contains the selected city
      final locationMatch =
          _selectedLocation == 'All' ||
              obj.location.toLowerCase().contains(_selectedLocation.toLowerCase());

      return categoryMatch && periodMatch && locationMatch;
    }).toList();

    return SliverGrid.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.0,
        mainAxisSpacing: 16.0,
        childAspectRatio: 0.72,
      ),
      itemCount: displayedObjects.length,
      itemBuilder: (context, index) {
        return ObjectCard(object: displayedObjects[index]);
      },
    );
  }

  /// Helper method to map our category labels to the object's category field
  String _mapCategory(String objectCategory) {
    // Map the 8 category labels to match object categories
    final categoryMap = {
      'Sculptures': 'Archaeology',
      'Paintings': 'Mosaic',
      'Ancient Coins': 'Archaeology',
      'Monuments': 'Mosaic',
      'Pottery': 'Pottery',
      'Jewellery': 'Historical Weapons',
      'Historical Weapons': 'Historical Weapons',
    };
    return categoryMap[objectCategory] ?? objectCategory;
  }

  /// Bottom navigation bar for all sections
  NavigationBar _buildBottomNav(BuildContext context) {
    return NavigationBar(
      selectedIndex: _selectedIndex,
      onDestinationSelected: (int index) {
        setState(() {
          _selectedIndex = index;
        });
      },
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.category_outlined),
          selectedIcon: Icon(Icons.category),
          label: 'Categories',
        ),
        NavigationDestination(
          icon: Icon(Icons.favorite_border),
          selectedIcon: Icon(Icons.favorite),
          label: 'Favorites',
        ),
        NavigationDestination(
          icon: Icon(Icons.history),
          selectedIcon: Icon(Icons.history_rounded),
          label: 'Timeline',
        ),
        NavigationDestination(
          icon: Icon(Icons.landscape),
          selectedIcon: Icon(Icons.landscape_rounded),
          label: 'Countries',
        ),
        NavigationDestination(
          icon: Icon(Icons.dashboard),
          selectedIcon: Icon(Icons.dashboard),
          label: 'Indian Heritage',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outlined),
          selectedIcon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colorScheme = Theme.of(context).colorScheme;

    // Determine the body widget based on selected index
    Widget _body;
    switch (_selectedIndex) {
      case 0:
        _body = _buildHomeBody(context, colorScheme);
        // App bar for home section
        // We'll set appBar below separately
        break;
      case 1:
        _body = const CategoriesScreen();
        break;
      case 2:
        _body = const FavoritesScreen();
        break;
      case 3:
        _body = const HistoricalTimelineScreen();
        break;
      case 4:
        _body = const CountryExplorationScreen();
        break;
      case 5:
        _body = const ProfileScreen();
        break;
      default:
        _body = _buildHomeBody(context, colorScheme);
    }

    // Determine app bar based on section
    Widget _appBar;
    if (_selectedIndex == 0) {
      _appBar = _buildHomeAppBar(colorScheme);
    } else if (_selectedIndex == 1) {
      _appBar = _buildOtherAppBar('Categories', colorScheme);
    } else if (_selectedIndex == 2) {
      _appBar = _buildOtherAppBar('Favorites', colorScheme);
    } else if (_selectedIndex == 3) {
      _appBar = _buildOtherAppBar('Timeline', colorScheme);
    } else if (_selectedIndex == 4) {
      _appBar = _buildOtherAppBar('Countries', colorScheme);
    } else {
      _appBar = _buildOtherAppBar('Profile', colorScheme);
    }

    return Scaffold(
      // App bar changes based on section
      appBar: _appBar,
      // Body based on selected index
      body: _body,
      // Bottom navigation bar
      bottomNavigationBar: _buildBottomNav(context),
    );
  }
}