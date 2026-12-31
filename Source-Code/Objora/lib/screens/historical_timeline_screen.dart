import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/heritage_object.dart';
import 'object_detail_screen.dart';

/// Interactive historical timeline displaying heritage objects
/// sorted chronologically by their historical periods.
class HistoricalTimelineScreen extends StatefulWidget {
  const HistoricalTimelineScreen({super.key});

  @override
  State<HistoricalTimelineScreen> createState() => _HistoricalTimelineScreenState();
}

class _HistoricalTimelineState extends State<HistoricalTimelineScreen> {
  // Sample heritage objects data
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

  // Historical period dates for sorting (approximate BCE/CE years)
  static const Map<String, int> _periodDates = {
    'New Kingdom': 1550, // c. 1550 BCE
    'Imperial Roman': 27, // 27 BCE - 476 CE
    'Viking Age': 800, // c. 800 - 1066 CE
    'Ming Dynasty': 1368, // 1368 - 1644 CE
  };

  // Sorted objects by historical period
  List<HeritageObject> get _sortedObjects {
    final sorted = List<HeritageObject>.from(_objects);
    sorted.sort((a, b) {
      final dateA = _periodDates[a.historicalPeriod] ?? 0;
      final dateB = _periodDates[b.historicalPeriod] ?? 0;
      return dateA.compareTo(dateB);
    });
    return sorted;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Historical Timeline'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: colorScheme.onSurface,
      ),
      body: Column(
        children: [
          // Timeline header with date range
          _buildTimelineHeader(colorScheme),
          // Timeline divider line
          Expanded(
            child: Container(
              color: colorScheme.surface,
              child: CustomPaint(
                painter: _TimelinePainter(_periodDates),
              ),
            ),
          ),
          // Timeline items
          _buildTimelineItems(colorScheme),
        ],
      ),
    );
  }

  /// Build timeline header with date range
  Widget _buildTimelineHeader(ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          // Start date marker
          _TimelineMarker(
            date: '1550 BCE',
            isStart: true,
            color: colorScheme.primary,
          ),
          const Spacer(),
          // End date marker
          _TimelineMarker(
            date: '1644 CE',
            isEnd: true,
            color: colorScheme.secondary,
          ),
        ],
      ),
    );
  }

  /// Build timeline item widgets
  Widget _buildTimelineItems(ColorScheme colorScheme) {
    return Expanded(
      child: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: _sortedObjects.length,
        itemBuilder: (context, index) {
          final object = _sortedObjects[index];
          final date = _periodDates[object.historicalPeriod] ?? 0;
          return _TimelineItem(
            object: object,
            date: date,
            color: colorScheme.primary,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ObjectDetailScreen(object: object),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

/// Custom painter for timeline line and markers
class _TimelinePainter extends CustomPainter {
  final Map<String, int> periodDates;

  _TimelinePainter(this.periodDates);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey[300]!
      ..strokeWidth = 2;

    // Calculate positions based on date range
    final minDate = periodDates.values.reduce(min);
    final maxDate = periodDates.values.reduce(max);
    final range = maxDate - minDate;

    // Draw horizontal line
    final offset = Offset(50, size.height / 2);
    final endOffset = Offset(size.width - 50, size.height / 2);
    canvas.drawLine(offset, endOffset, paint);

    // Draw markers for each period
    int index = 0;
    periodDates.forEach((period, date) {
      final normalizedDate = (date - minDate) / range;
      final x = 50 + (size.width - 100) * normalizedDate;
      final center = Offset(x, size.height / 2);

      // Draw circle marker
      final markerPaint = Paint()..color = Colors.blue;
      canvas.drawCircle(center, 8, markerPaint);

      // Draw connecting line from previous marker (skip first)
      if (index > 0) {
        final prevDate = periodDates.keys.elementAt(index - 1);
        final prevNormalized = (periodDates[prevNormalized] ?? 0 - minDate) / range;
        final prevX = 50 + (size.width - 100) * prevNormalized;
        final prevCenter = Offset(prevX, size.height / 2);
        canvas.drawLine(prevCenter, center, paint);
      }

      index++;
    });
  }

  @override
  bool shouldRepaint(covariant _TimelinePainter oldDelegate) => oldDelegate.periodDates != periodDates;
}

/// Timeline marker widget
class _TimelineMarker extends StatelessWidget {
  final String date;
  final Color color;
  final bool isStart;
  final bool isEnd;

  const _TimelineMarker({
    required this.date,
    required this.color,
    this.isStart = false,
    this.isEnd = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = isStart ? Colors.orange : isEnd ? Colors.purple : color;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            date,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

/// Timeline item widget
class _TimelineItem extends StatelessWidget {
  final HeritageObject object;
  final int date;
  final Color color;
  final VoidCallback onTap;

  const _TimelineItem({
    required this.object,
    required this.date,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        rowAxisAlignment: WrapAlignment.start,
        children: [
          // Timeline marker circle
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                // Simplified date display
                date > 0 ? '${date > 0 ? '' : ''}c. ${date.abs()}' : 'Unknown',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Object info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  object.name,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurface,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                const SizedBox(height: 2),
                Text(
                  object.historicalPeriod,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.normal,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}