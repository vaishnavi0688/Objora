import 'package:flutter/material.dart';
import '../models/heritage_object.dart';
import 'object_detail_screen.dart';

/// Country-wise heritage exploration screen featuring famous historical objects,
/// monuments, and cultural information organized by country.
class CountryExplorationScreen extends StatefulWidget {
  const CountryExplorationScreen({super.key});

  @override
  State<CountryExplorationScreen> createState() => _CountryExplorationScreenState();
}

class _CountryExplorationScreenState extends State<CountryExplorationScreen> {
  // Sample heritage objects organized by country
  final Map<String, List<HeritageObject>> _countryObjects = {
    'France': [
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
    ],
    'Italy': [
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
    ],
    'United Kingdom': [
      HeritageObject.fromAsset(
        id: '5',
        name: 'Stonehenge',
        category: 'Monuments',
        origin: 'Neolithic Britain',
        historicalPeriod: 'Neolithic',
        material: 'Sarsen stone and bluestone',
        location: 'Wiltshire, England',
        imagePath: '',
        description:
            'Prehistoric monument consisting of a ring of standing stones, one of the most famous landmarks in the world.',
      ),
      HeritageObject.fromAsset(
        id: '6',
        name: 'Hadrian\'s Wall',
        category: 'Monuments',
        origin: 'Roman Britain',
        historicalPeriod: 'Roman Britain',
        material: 'Stone and turf',
        location: 'Northern England',
        imagePath: '',
        description:
            'Roman fortification in Britain, built to protect the Roman province of Britannia from northern tribes.',
      ),
    ],
    'Egypt': [
      HeritageObject.fromAsset(
        id: '7',
        name: 'Great Pyramid of Giza',
        category: 'Monuments',
        origin: 'Ancient Egypt',
        historicalPeriod: 'Old Kingdom',
        material: 'Limestone and granite',
        location: 'Giza, Egypt',
        imagePath: '',
        description:
            'The oldest and largest of the three pyramids in the Giza pyramid complex, built as a tomb for Pharaoh Khufu.',
      ),
    ],
  };

  // Country list for the header
  static const List<String> _countries = [
    'All',
    'France',
    'Italy',
    'United Kingdom',
    'Egypt',
  ];

  // Filter state
  String _selectedCountry = 'All';

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: _buildAppBar(colorScheme),
      body: Column(
        children: [
          // Country filter chips
          _buildCountryFilterBar(colorScheme),
          // Expanded body with grid of objects
          Expanded(
            child: _buildCountryObjectsGrid(colorScheme),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  /// Build app bar with country title
  AppBar _buildAppBar(ColorScheme colorScheme) {
    return AppBar(
      title: Text(
        _selectedCountry == 'All' ? 'Countries' : _selectedCountry,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 24,
        ),
      ),
      backgroundColor: Colors.transparent,
      elevation: 0,
      foregroundColor: colorScheme.onSurface,
    );
  }

  /// Build country filter chips
  Widget _buildCountryFilterBar(ColorScheme colorScheme) {
    return Container(
      color: colorScheme.surface,
      child: Wrap(
        spacing: 8.0,
        runSpacing: 8.0,
        padding: const EdgeInsets.all(16.0),
        children: _countries.map((country) {
          final isSelected = country == _selectedCountry;
          return FilterChip(
            label: Text(
              country,
              style: TextStyle(
                color: isSelected ? colorScheme.primary : colorScheme.onSurface,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
            selected: isSelected,
            onSelected: (bool selected) {
              setState(() {
                _selectedCountry = selected ? country : 'All';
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

  /// Build grid of heritage objects filtered by country
  Widget _buildCountryObjectsGrid(ColorScheme colorScheme) {
    // Get objects for selected country or all objects
    final displayedObjects = _selectedCountry == 'All'
        ? _countryObjects.entries.expand((entry) => entry.value).toList()
        : _countryObjects[_selectedCountry] ?? [];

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