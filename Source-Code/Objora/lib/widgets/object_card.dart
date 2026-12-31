import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../screens/object_detail_screen.dart';
import '../models/heritage_object.dart';
import '../preferences.dart';
import '../widgets/page_transition.dart';

/// A card displaying a heritage object with image, title, and category.
/// Supports both local asset images and network URLs with proper
/// loading indicators and error handling via [cached_network_image].
/// Tapping the heart icon toggles favorite status.
class ObjectCard extends StatelessWidget {
  final HeritageObject object;

  const ObjectCard({
    super.key,
    required this.object,
  });

  /// Get the current favorite status from local storage
  Future<bool> _getIsFavorite() async {
    return await Preferences.isFavorite(object.id);
  }

  /// Toggle favorite status (add or remove from favorites)
  Future<void> _toggleFavorite(BuildContext context) async {
    final isCurrentlyFavorite = await _getIsFavorite();

    if (isCurrentlyFavorite) {
      await Preferences.removeFavorite(object.id);
    } else {
      await Preferences.addFavorite(object.id);
    }

    // Refresh the UI by rebuilding the parent widget
    // We use ScaffoldMessenger to show feedback
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isCurrentlyFavorite
              ? 'Removed from favorites'
              : 'Added to favorites',
        ),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          // Navigate to detail screen with the object's data
          Navigator.push(
            context,
            PageTransition.materialPageRoute(
              builder: (_) => ObjectDetailScreen(object: object),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image with cached network image support
              Expanded(
                child: FutureBuilder<bool>(
                  future: _getIsFavorite(),
                  builder: (context, snapshot) {
                    final isFavorite = snapshot.data ?? false;
                    return object.isNetworkImage
                        ? // Network image with loading and error handling
                          CachedNetworkImage(
                            imageUrl: object.imagePath,
                            placeholder: (context, url) => Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: colorScheme.surfaceVariant,
                              ),
                              child: const Center(
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor:
                                      AlwaysStoppedAnimation<Color>(colorScheme.primary),
                                ),
                              ),
                            ),
                            errorWidget: (context, url, error) => Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: colorScheme.error,
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.broken_image,
                                  size: 40,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            fit: BoxFit.cover,
                          )
                        : // Local asset image
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: colorScheme.surfaceVariant,
                              image: DecorationImage(
                                image: AssetImage(object.imagePath),
                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                  },
                ),
              ),
              const SizedBox(height: 8),
              // Heart icon button for favorites
              Align(
                alignment: Alignment.topRight,
                child: FutureBuilder<bool>(
                  future: _getIsFavorite(),
                  builder: (context, snapshot) {
                    final isFavorite = snapshot.data ?? false;
                    return IconButton(
                      icon: Icon(
                        isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: isFavorite
                            ? Color(0xFF6A1B9A) // Purple when favorited
                            : colorScheme.onSurfaceVariant,
                        size: 24,
                      ),
                      onPressed: () => _toggleFavorite(context),
                      tooltip: isFavorite
                          ? 'Remove from favorites'
                          : 'Add to favorites',
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
              // Title
              Text(
                object.name,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onSurface,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              // Category and era
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      object.category,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    object.era,
                    style: TextStyle(
                      fontSize: 10,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}