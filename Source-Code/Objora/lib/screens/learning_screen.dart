import 'package:flutter/material.dart';

/// Learning section featuring interesting historical facts, short educational
/// articles, and practical information about heritage preservation.
class LearningScreen extends StatelessWidget {
  const LearningScreen({super.key});

  static const List<Map<String, String>> _historicalFacts = [
    {
      'title': 'Granite Built Without Mortar',
      'fact':
          'The Brihadeeswarar Temple in Thanjavur was built using interlocking granite blocks with no cement or mortar, and it has stood strong for over 1,000 years.',
    },
    {
      'title': 'Over 2,500 Years of Literacy',
      'fact':
          'Pottery found at Keeladi in Tamil Nadu carries Tamil-Brahmi letters, showing that ordinary people knew how to read and write during the Sangam era.',
    },
    {
      'title': 'Lost-Wax Bronze Mastery',
      'fact':
          'Chola bronze statues were made using a wax model covered in clay. Each statue is unique because the clay mold is broken after the metal cools.',
    },
    {
      'title': 'Ancient Sea Trade With Rome',
      'fact':
          'Roman wine jars (amphorae) found at Arikamedu prove that ancient Tamil ports actively traded pearls, spices, and textiles with the Roman Empire.',
    },
    {
      'title': 'The Rust-Resistant Iron Pillar',
      'fact':
          'Delhi’s 4th-century Iron Pillar has survived more than 1,600 years in open weather with very little rust thanks to the special iron mix used by ancient smiths.',
    },
  ];

  static const List<Map<String, String>> _articles = [
    {
      'title': 'The Great Living Chola Temples',
      'readTime': '2 min read',
      'summary':
          'How Chola kings turned granite temples into centers of art, music, and learning.',
      'content':
          'Between the 10th and 12th centuries, the Chola dynasty built monumental stone temples at Thanjavur, Gangaikonda Cholapuram, and Darasuram. Beyond places of worship, these temples functioned as schools, treasuries, and gathering spaces for dancers, sculptors, and musicians. Today they are recognized by UNESCO as the Great Living Chola Temples.',
    },
    {
      'title': 'What Sangam Era Coins Tell Us',
      'readTime': '2 min read',
      'summary':
          'Small copper and gold coins reveal kingdoms, trade routes, and royal symbols.',
      'content':
          'Ancient coins are like tiny history books. Pandya coins often showed twin fish, Chola coins displayed a tiger, and Chera coins carried a bow. By studying where these coins are discovered, archaeologists can trace trade networks that stretched from South India across the Indian Ocean to Southeast Asia and Rome.',
    },
    {
      'title': 'Inside a Traditional Thanjavur Painting',
      'readTime': '2 min read',
      'summary':
          'Discover the bright pigments, raised gesso work, and gold foil technique.',
      'content':
          'Thanjavur paintings begin on a sturdy wooden plank covered with cloth and lime paste. Artists sketch the subject, build up raised decorations, press glass beads or semi-precious stones into place, and finish with delicate sheets of gold leaf. These luminous artworks have decorated South Indian homes and palaces for centuries.',
    },
  ];

  static const List<Map<String, String>> _preservationTips = [
    {
      'title': 'Never Touch or Scratch Artefacts',
      'detail':
          'Natural oils on our hands and sharp objects can slowly damage ancient stone carvings, paintings, and metal sculptures.',
    },
    {
      'title': 'Avoid Flash Photography',
      'detail':
          'Strong camera flashes fade old pigments on murals, textiles, and palm-leaf manuscripts over time.',
    },
    {
      'title': 'Keep Heritage Sites Clean',
      'detail':
          'Always carry away litter and plastic waste when visiting temples, forts, or archaeological sites.',
    },
    {
      'title': 'Document and Share Stories',
      'detail':
          'Learning local history and sharing accurate facts with friends and family keeps cultural traditions alive for future generations.',
    },
    {
      'title': 'Support Local Artisans',
      'detail':
          'Buying handmade crafts like Athangudi tiles, Thanjavur paintings, or traditional pottery helps keep ancient skills in practice.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Learn Heritage',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 24),
          ),
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: colorScheme.onSurface,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.lightbulb_outline), text: 'Facts'),
              Tab(icon: Icon(Icons.menu_book_outlined), text: 'Articles'),
              Tab(icon: Icon(Icons.shield_outlined), text: 'Preservation'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildFactsTab(colorScheme),
            _buildArticlesTab(colorScheme),
            _buildPreservationTab(colorScheme),
          ],
        ),
      ),
    );
  }

  Widget _buildFactsTab(ColorScheme colorScheme) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _historicalFacts.length,
      itemBuilder: (context, index) {
        final item = _historicalFacts[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: colorScheme.primary.withValues(alpha: 0.12),
                  child: Icon(Icons.auto_awesome, color: colorScheme.primary),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['title']!,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item['fact']!,
                        style: TextStyle(
                          fontSize: 14,
                          color: colorScheme.onSurfaceVariant,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildArticlesTab(ColorScheme colorScheme) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _articles.length,
      itemBuilder: (context, index) {
        final article = _articles[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          child: ExpansionTile(
            tilePadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            title: Text(
              article['title']!,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                '${article['readTime']} • ${article['summary']}',
                style: TextStyle(
                  fontSize: 13,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            children: [
              Text(
                article['content']!,
                style: TextStyle(
                  fontSize: 14,
                  color: colorScheme.onSurface,
                  height: 1.5,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPreservationTab(ColorScheme colorScheme) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: colorScheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            'Heritage preservation protects ancient monuments, artefacts, and traditions so future generations can learn from and enjoy them. Here is how you can help:',
            style: TextStyle(
              fontSize: 14,
              color: colorScheme.onSurface,
              height: 1.4,
            ),
          ),
        ),
        ..._preservationTips.map(
          (tip) => Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(14),
              leading: Icon(Icons.verified_user_outlined,
                  color: colorScheme.primary),
              title: Text(
                tip['title']!,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  tip['detail']!,
                  style: TextStyle(
                    fontSize: 13,
                    color: colorScheme.onSurfaceVariant,
                    height: 1.35,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
