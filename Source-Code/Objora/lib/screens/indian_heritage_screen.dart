import 'package:flutter/material.dart';
import '../models/heritage_object.dart';
import 'full_screen_image_viewer.dart';
import 'object_detail_screen.dart';

/// Dedicated Indian heritage section featuring the Taj Mahal, Thanjavur paintings,
/// Chola bronze sculptures and other historical objects.
class IndianHeritageScreen extends StatefulWidget {
  const IndianHeritageScreen({super.key});

  @override
  State<IndianHeritageScreen> createState() => _IndianHeritageScreenState;
}

class _IndianHeritageScreenState extends State<IndianHeritageScreen> {
  // Sample Indian heritage objects
  final List<HeritageObject> _indianObjects = const [
    HeritageObject.fromAsset(
      id: '1',
      name: 'Taj Mahal',
      category: 'Monuments',
      origin: 'Mughal Empire',
      historicalPeriod: '17th Century',
      material: 'White marble, precious stones',
      location: 'Agra, Uttar Pradesh',
      imagePath: 'assets/images/taj_mahal.png',
      description:
          'A famous white marble monument built by Emperor Shah Jahan in memory of his wife Mumtaz Mahal. It took over 20 years to build and is a UNESCO World Heritage Site admired around the world.',
    ),
    HeritageObject.fromAsset(
      id: '2',
      name: 'Thanjavur Painting',
      category: 'Paintings',
      origin: 'Thanjavur, Tamil Nadu',
      historicalPeriod: '16th-19th Century',
      material: 'Colorful dyes, gold leaf, glass beads on wood',
      location: 'Thanjavur Museum, Tamil Nadu',
      imagePath: 'assets/images/thanjavur_painting.png',
      description:
          'A traditional South Indian painting style made on wooden boards using bright colors, glass beads, and real gold leaf. Most paintings show Hindu gods and classic stories.',
    ),
    HeritageObject.fromAsset(
      id: '3',
      name: 'Chola Bronze Nataraja',
      category: 'Sculptures',
      origin: 'Chola Dynasty',
      historicalPeriod: '9th-13th Century',
      material: 'Bronze (pancha dhatu)',
      location: 'Various temples, Tamil Nadu',
      imagePath: 'assets/images/chola_bronze.png',
      description:
          'A bronze statue of Lord Shiva as Nataraja, the cosmic dancer. Made by Chola artists using melted metal in a wax mold, it symbolizes the cycle of creation and change.',
    ),
    HeritageObject.fromAsset(
      id: '4',
      name: 'Sun Temple Konark',
      category: 'Monuments',
      origin: 'Eastern Ganges',
      historicalPeriod: '13th Century',
      material: 'Black granite',
      location: 'Konark, Odisha',
      imagePath: 'assets/images/sun_temple.png',
      description:
          'A 13th-century temple dedicated to the Sun God Surya, designed to look like a giant stone chariot with 24 carved wheels. It is a UNESCO World Heritage Site in Odisha.',
    ),
    HeritageObject.fromAsset(
      id: '5',
      name: 'Iron Pillar of Delhi',
      category: 'Historical Artifacts',
      origin: 'Gupta Empire',
      historicalPeriod: '4th Century',
      material: 'Wrought iron',
      location: 'Qutb Minar complex, Delhi',
      imagePath: 'assets/images/iron_pillar.png',
      description:
          'A 7-meter tall iron pillar made in the 4th century CE. It is famous because it has hardly rusted even after more than 1,600 years, showing the skill of ancient Indian metalworkers.',
    ),
    HeritageObject.fromAsset(
      id: '6',
      name: 'Dilwara Jain Temples',
      category: 'Monuments',
      origin: 'Marwar Jain',
      historicalPeriod: '11th-13th Century',
      material: 'White marble',
      location: 'Mount Abu, Rajasthan',
      imagePath: 'assets/images/dilwara_temples.png',
      description:
          'A group of Jain temples built between the 11th and 13th centuries using white marble. They are well known for their very fine stone carvings on pillars, walls, and ceilings.',
    ),
  ];

  // Filter state
  String _selectedCategory = 'All';

  // Category labels for Indian heritage
  static const List<String> _categories = [
    'All',
    'Monuments',
    'Paintings',
    'Sculptures',
    'Historical Artifacts',
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: _buildAppBar(colorScheme),
      body: Column(
        children: [
          // Category filter bar
          _buildCategoryFilterBar(colorScheme),
          // Expanded grid of Indian heritage objects
          Expanded(
            child: _buildObjectsGrid(colorScheme),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  /// Build app bar with Indian heritage title
  AppBar _buildAppBar(ColorScheme colorScheme) {
    return AppBar(
      title: const Text(
        'Indian Heritage',
        style: TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 24,
        ),
      ),
      backgroundColor: Colors.transparent,
      elevation: 0,
      foregroundColor: colorScheme.onSurface,
      actions: [
        IconButton(
          icon: const Icon(Icons.photo_library_outlined),
          tooltip: 'Open full-screen gallery',
          onPressed: () {
            final displayedObjects = _selectedCategory == 'All'
                ? _indianObjects
                : _indianObjects
                    .where((obj) => obj.category == _selectedCategory)
                    .toList();
            if (displayedObjects.isEmpty) return;
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => FullScreenImageViewer(
                  objects: displayedObjects,
                  initialIndex: 0,
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  /// Build category filter chips
  Widget _buildCategoryFilterBar(ColorScheme colorScheme) {
    return Container(
      color: colorScheme.surface,
      child: Wrap(
        spacing: 8.0,
        runSpacing: 8.0,
        padding: const EdgeInsets.all(16.0),
        children: _categories.map((category) {
          final isSelected = category == _selectedCategory;
          return FilterChip(
            label: Text(
              category,
              style: TextStyle(
                color: isSelected ? colorScheme.primary : colorScheme.onSurface,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
            selected: isSelected,
            onSelected: (bool selected) {
              setState(() {
                _selectedCategory = selected ? category : 'All';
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
    );
  }

  /// Build grid of Indian heritage objects filtered by category
  Widget _buildObjectsGrid(ColorScheme colorScheme) {
    // Get objects for selected category or all objects
    final displayedObjects = _selectedCategory == 'All'
        ? _indianObjects
        : _indianObjects.where((obj) => obj.category == _selectedCategory).toList();

    return GridView.builder(
      padding: const EdgeInsets.all(16.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.0,
        mainAxisSpacing: 16.0,
        childAspectRatio: 0.72,
      ),
      itemCount: displayedObjects.length,
      itemBuilder: (context, index) {
        final object = displayedObjects[index];
        return ObjectCard(object: object);
      },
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