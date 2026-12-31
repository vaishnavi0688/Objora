import 'package:flutter/material.dart';
import '../models/heritage_object.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<HeritageObject> _allObjects = _loadSampleObjects();
  List<HeritageObject> _searchResults = [];
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _searchResults = _allObjects;
    _controller.addListener(_onControllerChanged);
  }

  List<HeritageObject> _loadSampleObjects() {
    return const [
      HeritageObject(
        id: '1',
        name: 'Ancient Egyptian Statue',
        category: 'Archaeology',
        era: 'New Kingdom',
        location: 'Louvre Museum, Paris',
        imagePath: 'assets/images/egyptian_statue.png',
        description:
            'A limestone statue of a pharaoh from the 18th dynasty.',
      ),
      HeritageObject(
        id: '2',
        name: 'Roman Mosaic',
        category: 'Mosaic',
        era: 'Imperial Roman',
        location: 'Capitol Museum, Rome',
        imagePath: 'assets/images/roman_mosaic.png',
        description:
            'Intricate mosaic floor depicting daily life in ancient Rome.',
      ),
      HeritageObject(
        id: '3',
        name: 'Viking Sword',
        category: 'Weaponry',
        era: 'Viking Age',
        location: 'Historical Museum, Oslo',
        imagePath: 'assets/images/viking_sword.png',
        description:
            'A beautifully forged Viking double-edged sword.',
      ),
      HeritageObject(
        id: '4',
        name: 'Chinese Porcelain',
        category: 'Ceramics',
        era: 'Ming Dynasty',
        location: 'British Museum, London',
        imagePath: 'assets/images/chinese_porcelain.png',
        description:
            'Delicate porcelain vase with hand-painted dragon motifs.',
      ),
    ];
  }

  void _onControllerChanged() {
    final query = _controller.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _searchResults = _allObjects;
      } else {
        _searchResults = _allObjects.where((obj) {
          return obj.name.toLowerCase().contains(query) ||
              obj.category.toLowerCase().contains(query) ||
              obj.era.toLowerCase().contains(query) ||
              obj.location.toLowerCase().contains(query);
        }).toList();
      }
    });
  }

  void _clearSearch() {
    _controller.clear();
    setState(() {
      _searchResults = _allObjects;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: _buildAppBar(context),
      body: _buildBody(context),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      title: const Text('Search'),
      actions: [
        IconButton(
          icon: const Icon(Icons.close),
          tooltip: 'Close',
          onPressed: () {
            // Return to home
            Navigator.pop(context);
          },
        ),
      ],
    );
  }

  Widget _buildBody(BuildContext context) {
    if (_isSearching && _searchResults.isNotEmpty) {
      return _buildSearchResults();
    } else if (_isSearching && _searchResults.isEmpty) {
      return _buildNoResults();
    } else {
      return _buildSearchBar(context);
    }
  }

  Widget _buildSearchBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        controller: _controller,
        decoration: InputDecoration(
          hintText: 'Search heritage objects...',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: _searchResults.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: _clearSearch,
                )
              : null,
          filled: true,
          fillColor: colorScheme.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
          contentPadding:
              const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
        ),
        onChanged: (_) => setState(() {}),
      ),
    );
  }

  Widget _buildSearchResults() {
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        final obj = _searchResults[index];
        return Card(
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            contentPadding: const EdgeInsets.all(12),
            leading: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: AssetImage(obj.imagePath),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            title: Text(
              obj.name,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            onTap: () {
              // Navigate to detail screen
            },
          ),
        );
      },
    );
  }

  Widget _buildNoResults() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 80,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: 16),
          Text(
            'No heritage objects found.',
            style: TextStyle(
              fontSize: 18,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try different keywords or browse categories.',
            style: TextStyle(
              fontSize: 14,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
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
          icon: Icon(Icons.search),
          selectedIcon: Icon(Icons.search_rounded),
          label: 'Search',
        ),
        NavigationDestination(
          icon: Icon(Icons.grid_view),
          selectedIcon: Icon(Icons.grid_view_rounded),
          label: 'Browse',
        ),
      ],
    );
  }
}