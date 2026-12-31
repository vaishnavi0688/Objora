import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/heritage_object.dart';
import '../preferences.dart';

/// Detailed information page for a heritage object.
/// Shows:
/// - Hero transition image
/// - Name, origin, historical period, material, category, location
/// - Full description
/// - Favorite toggle button
class ObjectDetailScreen extends StatefulWidget {
  final HeritageObject object;

  const ObjectDetailScreen({
    required this.object,
    super.key,
  });

  @override
  State<ObjectDetailScreen> createState() => _ObjectDetailScreenState;
}

class _ObjectDetailScreenState extends State<ObjectDetailScreen>
    with SingleTickerProviderStateMixin {
  // Animation controller for hero transition
  late final AnimationController _controller;
  late final Animation<double> _animation;
  // Favorite state - loaded asynchronously
  late Future<bool> _isFavoriteFuture;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
    _isFavoriteFuture = Preferences.isFavorite(widget.object.id);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      // App bar with title and back button - no bottom navigation bar on detail screen
      appBar: AppBar(
        title: Text(
          widget.object.name,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 22,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Back to Home',
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        actions: [
          // Favorite toggle button - will show based on future value
          FutureBuilder<bool>(
            future: _isFavoriteFuture,
            builder: (context, snapshot) {
              final isFavorite = snapshot.data ?? false;
              return IconButton(
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Color(0xFF6A1B9A) : colorScheme.primary,
                ),
                tooltip: isFavorite ? 'Remove from favorites' : 'Add to favorites',
                onPressed: () async {
                  await Preferences.toggleFavorite(widget.object);
                  // Refresh the favorite state by re-fetching
                  setState(() {
                    _isFavoriteFuture = Preferences.isFavorite(widget.object.id);
                  });
                  // Show feedback
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        isFavorite ? 'Removed from favorites' : 'Added to favorites',
                      ),
                      duration: const Duration(seconds: 1),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ],
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: colorScheme.onSurface,
      ),
      // No bottom navigation bar - this is a detail screen
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero image transition section
            _buildHeroImage(context),
            const SizedBox(height: 24),
            // Details column
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name header
                  Text(
                    widget.object.name,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Origin row
                  _buildMetadataRow(
                    context,
                    icon: Icons.terrain,
                    label: 'Origin',
                    value: widget.object.origin,
                  ),
                  const Divider(height: 24, thickness: 1),
                  // Historical period row
                  _buildMetadataRow(
                    context,
                    icon: Icons.calendar_today,
                    label: 'Historical Period',
                    value: widget.object.historicalPeriod,
                  ),
                  const Divider(height: 24, thickness: 1),
                  // Material row
                  _buildMetadataRow(
                    context,
                    icon: Icons.inventory,
                    label: 'Material',
                    value: widget.object.material,
                  ),
                  const Divider(height: 24, thickness: 1),
                  // Location row
                  _buildMetadataRow(
                    context,
                    icon: Icons.location_on,
                    label: 'Location',
                    value: widget.object.location,
                  ),
                  const Divider(height: 24, thickness: 1),
                  // Category row
                  _buildMetadataRow(
                    context,
                    icon: Icons.category,
                    label: 'Category',
                    value: widget.object.category,
                  ),
                  const SizedBox(height: 24),
                  // Description
                  Text(
                    widget.object.description,
                    style: TextStyle(
                      fontSize: 16,
                      color: colorScheme.onSurface,
                      height: 1.7,
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Favorite button
                  _buildFavoriteButton(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build hero image with smooth transition and cached image loading
  Widget _buildHeroImage(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 250,
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(
          bottom: Radius.circular(24),
        ),
        child: widget.object.isNetworkImage
            ? // Network image with cached_network_image
              CachedNetworkImage(
                imageUrl: widget.object.imagePath,
                placeholder: (context, url) => Container(
                  width: double.infinity,
                  height: 250,
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceVariant,
                    borderRadius: const BorderRadius
                        .vertical(bottom: Radius.circular(24)),
                  ),
                  child: const Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor:
                          AlwaysStoppedAnimation<Color>(Color(0xFF6A1B9A)),
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  width: double.infinity,
                  height: 250,
                  decoration: BoxDecoration(
                    color: colorScheme.error,
                    borderRadius: const BorderRadius
                        .vertical(bottom: Radius.circular(24)),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.broken_image,
                      size: 60,
                      color: Colors.white,
                    ),
                  ),
                ),
                fit: BoxFit.cover,
              )
            : // Local asset image
              Container(
                width: double.infinity,
                height: 250,
                decoration: BoxDecoration(
                  color: colorScheme.surfaceVariant,
                  borderRadius: const BorderRadius
                      .vertical(bottom: Radius.circular(24)),
                  image: DecorationImage(
                    image: AssetImage(widget.object.imagePath),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
      ),
    );
  }

  /// Build a metadata row with icon, value, and label
  Row _buildMetadataRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Icon(icon, size: 20, color: colorScheme.primary),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: colorScheme.onSurface,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  /// Build favorite toggle button
  Widget _buildFavoriteButton(BuildContext context) {
    return FutureBuilder<bool>(
      future: _isFavoriteFuture,
      builder: (context, snapshot) {
        final isFavorite = snapshot.data ?? false;
        return SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton.icon(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Color(0xFF6A1B9A) : null,
            ),
            label: Text(
              isFavorite ? 'Remove from favorites' : 'Add to favorites',
              style: const TextStyle(
                color: Colors.white,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: isFavorite ? Color(0xFF6A1B9A) : Color(0xFFE8E8E8),
              foregroundColor: Colors.black87,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () async {
              await Preferences.toggleFavorite(widget.object);
              // Refresh the favorite state by re-fetching
              setState(() {
                _isFavoriteFuture = Preferences.isFavorite(widget.object.id);
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isFavorite ? 'Removed from favorites' : 'Added to favorites',
                  ),
                  duration: const Duration(seconds: 1),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}