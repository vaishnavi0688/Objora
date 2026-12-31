import 'package:flutter/material.dart';

/// Represents an educational notification shown in the app.
class HeritageNotification {
  final String id;
  final String title;
  final String message;
  final String category; // 'Updates', 'Featured', or 'Facts'
  final String timeAgo;
  final IconData icon;
  final bool isRead;

  const HeritageNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.category,
    required this.timeAgo,
    required this.icon,
    this.isRead = false,
  });

  HeritageNotification copyWith({bool? isRead}) {
    return HeritageNotification(
      id: id,
      title: title,
      message: message,
      category: category,
      timeAgo: timeAgo,
      icon: icon,
      isRead: isRead ?? this.isRead,
    );
  }
}

/// Notification center displaying educational updates, featured heritage
/// objects, and interesting historical facts.
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  static const List<String> _categories = [
    'All',
    'Updates',
    'Featured',
    'Facts',
  ];

  String _selectedCategory = 'All';

  late List<HeritageNotification> _notifications = [
    const HeritageNotification(
      id: 'n-1',
      title: 'Featured: Brihadeeswarar Temple',
      message:
          'Explore how King Raja Raja Chola I built this towering granite temple in 1010 CE using interlocking stones with no mortar.',
      category: 'Featured',
      timeAgo: '2h ago',
      icon: Icons.temple_hindu_outlined,
    ),
    const HeritageNotification(
      id: 'n-2',
      title: 'New Heritage Quiz Available',
      message:
          'Test your knowledge of Tamil Nadu temples, Chola bronzes, Sangam coins, and Keeladi pottery in the Heritage Quiz.',
      category: 'Updates',
      timeAgo: '5h ago',
      icon: Icons.quiz_outlined,
    ),
    const HeritageNotification(
      id: 'n-3',
      title: 'Did You Know? Keeladi Script',
      message:
          'Black-and-red ware pottery excavated at Keeladi bears Tamil-Brahmi letters, showing literacy over 2,500 years ago.',
      category: 'Facts',
      timeAgo: '1d ago',
      icon: Icons.lightbulb_outline,
    ),
    const HeritageNotification(
      id: 'n-4',
      title: 'Featured: Chola Bronze Nataraja',
      message:
          'Zoom into the fine details of lost-wax bronze casting using the new full-screen image viewer.',
      category: 'Featured',
      timeAgo: '2d ago',
      icon: Icons.auto_awesome,
      isRead: true,
    ),
    const HeritageNotification(
      id: 'n-5',
      title: 'New Learning Articles Added',
      message:
          'Read student-friendly articles on the Great Living Chola Temples, Sangam Era Coins, and Thanjavur Paintings.',
      category: 'Updates',
      timeAgo: '3d ago',
      icon: Icons.menu_book_outlined,
      isRead: true,
    ),
    const HeritageNotification(
      id: 'n-6',
      title: 'Did You Know? Roman Trade',
      message:
          'Roman amphorae found at Arikamedu show that ancient Tamil ports traded pearls and spices across the sea with Rome.',
      category: 'Facts',
      timeAgo: '4d ago',
      icon: Icons.public,
      isRead: true,
    ),
  ];

  int get _unreadCount => _notifications.where((n) => !n.isRead).length;

  void _markAllAsRead() {
    setState(() {
      _notifications =
          _notifications.map((n) => n.copyWith(isRead: true)).toList();
    });
  }

  void _markAsRead(String id) {
    setState(() {
      _notifications = _notifications
          .map((n) => n.id == id ? n.copyWith(isRead: true) : n)
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final filtered = _selectedCategory == 'All'
        ? _notifications
        : _notifications
            .where((n) => n.category == _selectedCategory)
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Notifications',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 24),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: colorScheme.onSurface,
        actions: [
          if (_unreadCount > 0)
            TextButton(
              onPressed: _markAllAsRead,
              child: const Text('Mark all read'),
            ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: _categories.map((category) {
                  final isSelected = category == _selectedCategory;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(category),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          _selectedCategory = selected ? category : 'All';
                        });
                      },
                      selectedColor:
                          colorScheme.primary.withValues(alpha: 0.12),
                      checkmarkColor: colorScheme.primary,
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final item = filtered[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: item.isRead
                        ? BorderSide.none
                        : BorderSide(
                            color: colorScheme.primary.withValues(alpha: 0.4),
                          ),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(14),
                    onTap: () => _markAsRead(item.id),
                    leading: CircleAvatar(
                      backgroundColor:
                          colorScheme.primary.withValues(alpha: 0.12),
                      child: Icon(item.icon, color: colorScheme.primary),
                    ),
                    title: Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.title,
                            style: TextStyle(
                              fontWeight: item.isRead
                                  ? FontWeight.w600
                                  : FontWeight.w800,
                              fontSize: 15,
                            ),
                          ),
                        ),
                        if (!item.isRead)
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: colorScheme.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.message,
                            style: TextStyle(
                              fontSize: 13,
                              color: colorScheme.onSurfaceVariant,
                              height: 1.35,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${item.category} • ${item.timeAgo}',
                            style: TextStyle(
                              fontSize: 12,
                              color: colorScheme.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
