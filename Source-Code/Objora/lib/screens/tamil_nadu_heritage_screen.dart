import 'package:flutter/material.dart';
import '../models/heritage_object.dart';
import '../widgets/object_card.dart';
import 'full_screen_image_viewer.dart';

/// Dedicated Tamil Nadu heritage collections featuring temples, traditional sculptures,
/// ancient coins, pottery, and cultural artefacts.
class TamilNaduHeritageScreen extends StatefulWidget {
  const TamilNaduHeritageScreen({super.key});

  @override
  State<TamilNaduHeritageScreen> createState() => _TamilNaduHeritageScreenState();
}

class _TamilNaduHeritageScreenState extends State<TamilNaduHeritageScreen> {
  // Sample Tamil Nadu heritage objects
  final List<HeritageObject> _tamilNaduObjects = const [
    // Temples
    HeritageObject.fromAsset(
      id: 'tn-1',
      name: 'Brihadeeswarar Temple',
      category: 'Temples',
      origin: 'Chola Dynasty',
      historicalPeriod: '11th Century (1010 CE)',
      material: 'Granite',
      location: 'Thanjavur, Tamil Nadu',
      imagePath: 'assets/images/brihadeeswarar_temple.png',
      description:
          'Built by King Raja Raja Chola I in 1010 CE, this giant granite temple is dedicated to Lord Shiva. Its tower is over 60 meters tall, and it is a UNESCO World Heritage Site that shows the skill of Chola builders.',
    ),
    HeritageObject.fromAsset(
      id: 'tn-2',
      name: 'Meenakshi Amman Temple',
      category: 'Temples',
      origin: 'Pandya & Nayak Dynasties',
      historicalPeriod: '16th-17th Century',
      material: 'Granite, stucco, vibrant pigments',
      location: 'Madurai, Tamil Nadu',
      imagePath: 'assets/images/meenakshi_temple.png',
      description:
          'This famous temple in Madurai has very tall, colorful gateway towers called gopurams. Each tower is covered with thousands of stone and painted figures telling stories from Hindu traditions.',
    ),
    HeritageObject.fromAsset(
      id: 'tn-3',
      name: 'Shore Temple',
      category: 'Temples',
      origin: 'Pallava Dynasty',
      historicalPeriod: '8th Century (700-728 CE)',
      material: 'Cut granite blocks',
      location: 'Mahabalipuram, Tamil Nadu',
      imagePath: 'assets/images/shore_temple.png',
      description:
          'Built right beside the Bay of Bengal in the 8th century, the Shore Temple is one of the oldest stone temples in South India. Pallava builders used cut granite blocks so it could stand against sea winds and waves.',
    ),
    // Traditional Sculptures
    HeritageObject.fromAsset(
      id: 'tn-4',
      name: 'Chola Bronze Nataraja',
      category: 'Sculptures',
      origin: 'Chola Dynasty',
      historicalPeriod: '9th-13th Century',
      material: 'Bronze (panchaloha)',
      location: 'Thanjavur & Chidambaram, Tamil Nadu',
      imagePath: 'assets/images/chola_bronze.png',
      description:
          'This famous bronze statue shows Lord Shiva dancing inside a ring of fire. Chola artists used the lost-wax casting method to make fine details, and the dance represents the cycle of creation and change.',
    ),
    HeritageObject.fromAsset(
      id: 'tn-5',
      name: 'Descent of the Ganges Relief',
      category: 'Sculptures',
      origin: 'Pallava Dynasty',
      historicalPeriod: '7th Century',
      material: 'Monolithic granite',
      location: 'Mahabalipuram, Tamil Nadu',
      imagePath: 'assets/images/ganges_relief.png',
      description:
          'Carved into two huge outdoor granite rocks, this 7th-century sculpture shows animals, people, and gods gathering together. It tells old Indian stories including the legend of the Ganges river coming down to Earth.',
    ),
    // Ancient Coins
    HeritageObject.fromAsset(
      id: 'tn-6',
      name: 'Chola Gold Kahavanu Coin',
      category: 'Ancient Coins',
      origin: 'Chola Dynasty',
      historicalPeriod: '10th-11th Century',
      material: 'Gold',
      location: 'Tamil Nadu (Maritime Trade Hoards)',
      imagePath: 'assets/images/chola_coin.png',
      description:
          'This gold coin was used during the rule of Rajaraja Chola I for trade and taxes. It shows royal symbols like the tiger (Chola), fish (Pandya), and bow (Chera) to mark the king’s power.',
    ),
    HeritageObject.fromAsset(
      id: 'tn-7',
      name: 'Pandya Copper Coin',
      category: 'Ancient Coins',
      origin: 'Pandya Dynasty',
      historicalPeriod: '1st Century BCE - 3rd Century CE',
      material: 'Copper',
      location: 'Madurai & Korkai, Tamil Nadu',
      imagePath: 'assets/images/pandya_coin.png',
      description:
          'This ancient square copper coin comes from the Pandya kingdom of the Sangam era. It carries the twin fish symbol and helps historians learn about trade, pearls, and daily life in old Tamilakam.',
    ),
    // Pottery
    HeritageObject.fromAsset(
      id: 'tn-8',
      name: 'Keeladi Black-and-Red Ware',
      category: 'Pottery',
      origin: 'Sangam Era Civilization',
      historicalPeriod: '6th Century BCE',
      material: 'Fired terracotta clay',
      location: 'Keeladi, Sivaganga District, Tamil Nadu',
      imagePath: 'assets/images/keeladi_pottery.png',
      description:
          'Found during excavations at Keeladi, these pots are black on the inside and red on the outside. Some have Tamil-Brahmi letters scratched into them, showing that ordinary people could read and write over 2,500 years ago.',
    ),
    HeritageObject.fromAsset(
      id: 'tn-9',
      name: 'Arikamedu Roman Amphora',
      category: 'Pottery',
      origin: 'Indo-Roman Trade Network',
      historicalPeriod: '1st Century BCE - 1st Century CE',
      material: 'Terracotta clay',
      location: 'Arikamedu, Puducherry-Tamil Nadu coast',
      imagePath: 'assets/images/arikamedu_amphora.png',
      description:
          'These tall clay jars had two handles and were used to carry wine and olive oil on ships. Finding them at Arikamedu proves that ancient Tamil ports traded by sea with the Roman Empire.',
    ),
    // Cultural Artefacts
    HeritageObject.fromAsset(
      id: 'tn-10',
      name: 'Thanjavur Painting',
      category: 'Cultural Artefacts',
      origin: 'Thanjavur Maratha & Nayak Era',
      historicalPeriod: '16th-19th Century',
      material: 'Pigments, gold leaf, glass beads on wood',
      location: 'Thanjavur, Tamil Nadu',
      imagePath: 'assets/images/thanjavur_painting.png',
      description:
          'Thanjavur paintings are known for bright colors, raised patterns, glass beads, and thin gold leaf pasted onto wooden boards. Artists usually painted Hindu gods and traditional stories in royal courts and temples.',
    ),
    HeritageObject.fromAsset(
      id: 'tn-11',
      name: 'Chettinad Athangudi Tile',
      category: 'Cultural Artefacts',
      origin: 'Nattukottai Chettiar Heritage',
      historicalPeriod: '19th-20th Century',
      material: 'Local river sand, cement, natural oxides',
      location: 'Athangudi, Karaikudi, Tamil Nadu',
      imagePath: 'assets/images/athangudi_tile.png',
      description:
          'These handmade floor tiles are crafted in Athangudi village using local sand, cement, and natural colors poured on glass plates. They stay cool in hot weather and are famous in historic Chettinad houses.',
    ),
  ];

  // Filter state
  String _selectedCategory = 'All';

  // Category labels for Tamil Nadu heritage
  static const List<String> _categories = [
    'All',
    'Temples',
    'Sculptures',
    'Ancient Coins',
    'Pottery',
    'Cultural Artefacts',
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: _buildAppBar(colorScheme),
      body: Column(
        children: [
          _buildCategoryFilterBar(colorScheme),
          Expanded(
            child: _buildObjectsGrid(colorScheme),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  /// Build app bar with Tamil Nadu heritage title
  AppBar _buildAppBar(ColorScheme colorScheme) {
    return AppBar(
      title: const Text(
        'Tamil Nadu Heritage',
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
                ? _tamilNaduObjects
                : _tamilNaduObjects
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
      width: double.infinity,
      color: colorScheme.surface,
      padding: const EdgeInsets.all(16.0),
      child: Wrap(
        spacing: 8.0,
        runSpacing: 8.0,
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
            selectedColor: colorScheme.primary.withValues(alpha: 0.1),
            checkmarkColor: colorScheme.primary,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          );
        }).toList(),
      ),
    );
  }

  /// Build grid of Tamil Nadu heritage objects filtered by category
  Widget _buildObjectsGrid(ColorScheme colorScheme) {
    final displayedObjects = _selectedCategory == 'All'
        ? _tamilNaduObjects
        : _tamilNaduObjects
            .where((obj) => obj.category == _selectedCategory)
            .toList();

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
      onDestinationSelected: (int index) {
        if (index == 0) {
          Navigator.of(context).maybePop();
        }
      },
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
