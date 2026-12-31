import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/heritage_object.dart';

/// Full-screen image viewer for exploring heritage object images with
/// pinch-to-zoom, pan, double-tap zoom, and swipe navigation.
class FullScreenImageViewer extends StatefulWidget {
  final List<HeritageObject> objects;
  final int initialIndex;

  const FullScreenImageViewer({
    required this.objects,
    this.initialIndex = 0,
    super.key,
  });

  @override
  State<FullScreenImageViewer> createState() => _FullScreenImageViewerState();
}

class _FullScreenImageViewerState extends State<FullScreenImageViewer> {
  late final PageController _pageController;
  late int _currentIndex;
  bool _isZoomed = false;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex.clamp(0, widget.objects.length - 1);
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentObject = widget.objects[_currentIndex];

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Swipeable gallery; horizontal swiping pauses while zoomed in.
          PageView.builder(
            controller: _pageController,
            physics: _isZoomed
                ? const NeverScrollableScrollPhysics()
                : const BouncingScrollPhysics(),
            itemCount: widget.objects.length,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
                _isZoomed = false;
              });
            },
            itemBuilder: (context, index) {
              return _ZoomableHeritageImage(
                object: widget.objects[index],
                onZoomChanged: (zoomed) {
                  if (_isZoomed != zoomed) {
                    setState(() {
                      _isZoomed = zoomed;
                    });
                  }
                },
              );
            },
          ),
          // Top bar with close button and image counter
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    tooltip: 'Close image viewer',
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.black54,
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  if (widget.objects.length > 1)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        '${_currentIndex + 1} / ${widget.objects.length}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          // Bottom caption bar
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Colors.black87, Colors.transparent],
                ),
              ),
              child: SafeArea(
                top: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      currentObject.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${currentObject.origin} • ${currentObject.historicalPeriod}',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ZoomableHeritageImage extends StatefulWidget {
  final HeritageObject object;
  final ValueChanged<bool> onZoomChanged;

  const _ZoomableHeritageImage({
    required this.object,
    required this.onZoomChanged,
  });

  @override
  State<_ZoomableHeritageImage> createState() => _ZoomableHeritageImageState();
}

class _ZoomableHeritageImageState extends State<_ZoomableHeritageImage> {
  final TransformationController _transformController =
      TransformationController();

  @override
  void dispose() {
    _transformController.dispose();
    super.dispose();
  }

  void _handleDoubleTap() {
    final currentScale = _transformController.value.getMaxScaleOnAxis();
    if (currentScale > 1.05) {
      _transformController.value = Matrix4.identity();
      widget.onZoomChanged(false);
    } else {
      _transformController.value = Matrix4.identity()..scale(2.5);
      widget.onZoomChanged(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final image = widget.object.isNetworkImage
        ? CachedNetworkImage(
            imageUrl: widget.object.imagePath,
            fit: BoxFit.contain,
            placeholder: (context, url) => const Center(
              child: CircularProgressIndicator(color: Colors.white),
            ),
            errorWidget: (context, url, error) => const Center(
              child: Icon(Icons.broken_image, size: 64, color: Colors.white54),
            ),
          )
        : Image.asset(
            widget.object.imagePath,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => const Center(
              child: Icon(Icons.broken_image, size: 64, color: Colors.white54),
            ),
          );

    return GestureDetector(
      onDoubleTap: _handleDoubleTap,
      child: Center(
        child: InteractiveViewer(
          transformationController: _transformController,
          minScale: 1.0,
          maxScale: 4.0,
          onInteractionEnd: (_) {
            final scale = _transformController.value.getMaxScaleOnAxis();
            widget.onZoomChanged(scale > 1.05);
          },
          child: image,
        ),
      ),
    );
  }
}
