import 'package:flutter/material.dart';
import '../models/heritage_object.dart';

/// Model for storing recent search queries
class RecentSearches {
  static const _key = 'recent_searches';
  static const _maxItems = 5;

  /// Add a search query to the recent list
  static void add(String query) {
    if (query.isEmpty) return;
    
    final sharedPrefs = SharedPreferences.getInstanceSync();
    var searches = sharedPrefs.getStringList(_key) ?? [];
    
    // Remove if already exists (to move to front)
    searches.removeWhere((s) => s.toLowerCase() == query.toLowerCase());
    
    // Add to front
    searches.insert(0, query);
    
    // Keep only max items
    searches.removeLastWhere((s) => searches.indexOf(s) >= _maxItems);
    
    sharedPrefs.setStringList(_key, searches);
  }

  /// Get all recent searches
  static List<String> getAll() {
    final sharedPrefs = SharedPreferences.getInstanceSync();
    return sharedPrefs.getStringList(_key) ?? [];
  }

  /// Clear all recent searches
  static void clear() {
    final sharedPrefs = SharedPreferences.getInstanceSync();
    sharedPrefs.remove(_key);
  }
}

/// Search screen for heritage objects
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
  List<String> _recentSearches = [];

  @override
  void initState() {
    super.initState();
    _loadRecentSearches();
    _searchResults = _allObjects;
    _controller.addListener(_onControllerChanged);
  }

  void _loadRecentSearches() {
    _recentSearches = RecentSearches.getAll();
    setState(() {});
  }

  List<HeritageObject> _loadSampleObjects() {
    return const [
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
  }

  void _onControllerChanged() async {
    final query = _controller.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _searchResults = _allObjects;
        // Show recent searches when not searching
      } else {
        _searchResults = _allObjects.where((obj) {
          return obj.name.toLowerCase().contains(query) ||
              obj.category.toLowerCase().contains(query) ||
              obj.historicalPeriod.toLowerCase().contains(query) ||
              obj.location.toLowerCase().contains(query);
        }).toList();
      }
    });
    
    // Add to recent searches
    await RecentSearches.add(_controller.text);
    _loadRecentSearches();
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
              : _recentSearches.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.history),
                      tooltip: 'Recent searches',
                      onPressed: () {
                        // Show recent searches dropdown (could implement full sheet)
                        setState(() {});
                      },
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

  Widget _buildRecentSearchesChipList(BuildContext context) {
    if (_recentSearches.isEmpty) return const SizedBox.shrink();
    
    return Wrap(
      spacing: 8.0,
      runSpacing: 8.0,
      children: _recentSearches.map((search) {
        return FilterChip(
          label: Text(search),
          selected: false,
          onSelected: (bool selected) {
            _controller.text = search;
            _onControllerChanged();
          },
          backgroundColor: colorScheme.surface,
          selectedColor: colorScheme.primary.withOpacity(0.1),
          checkmarkColor: colorScheme.primary,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        );
      }).toList(),
    );
  }

  Widget _buildSearchResults() {
    return Column(
      children: [
        // Recent searches section if no results or alongside
        _buildRecentSearchesChipList(context),
        Expanded(
          child: ListView.builder(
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
          ),
        ),
      ],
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
          const SizedBox(height: 8),
          // Show recent searches even on no results
          if (_recentSearches.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Text(
                'Recent searches: ${_recentSearches.join(', ')}',
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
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