/// Model representing a heritage/cultural object.
class HeritageObject {
  final String id;
  final String name;
  final String category;
  /// Origin/civilization of the object (e.g., "Ancient Egypt", "Roman Empire", "Viking culture")
  final String origin;
  /// Historical period/material (e.g., "New Kingdom", "Imperial Roman", "Bronze Age", "Silver")
  final String historicalPeriod;
  /// Construction material (e.g., "Limestone", "Bronze", "Gold", "Porcelain", "Iron")
  final String material;
  final String location;
  /// Can be an asset path (e.g., 'assets/images/object.jpg') or a network URL.
  final String imagePath;
  /// Indicates if [imagePath] is a network URL or a local asset.
  final bool isNetworkImage;
  final String description;

  const HeritageObject({
    required this.id,
    required this.name,
    required this.category,
    required this.origin,
    required this.historicalPeriod,
    required this.material,
    required this.location,
    required this.imagePath,
    required this.isNetworkImage,
    required this.description,
  });

  /// Factory constructor for assets (local images).
  factory HeritageObject.fromAsset({
    required String id,
    required String name,
    required String category,
    required String origin,
    required String historicalPeriod,
    required String material,
    required String location,
    required String imagePath,
    required String description,
  }) {
    return HeritageObject(
      id: id,
      name: name,
      category: category,
      origin: origin,
      historicalPeriod: historicalPeriod,
      material: material,
      location: location,
      imagePath: imagePath,
      isNetworkImage: false,
      description: description,
    );
  }

  /// Factory constructor for network images.
  factory HeritageObject.fromNetwork({
    required String id,
    required String name,
    required String category,
    required String origin,
    required String historicalPeriod,
    required String material,
    required String location,
    required String imageUrl,
    required String description,
  }) {
    return HeritageObject(
      id: id,
      name: name,
      category: category,
      origin: origin,
      historicalPeriod: historicalPeriod,
      material: material,
      location: location,
      imagePath: imageUrl,
      isNetworkImage: true,
      description: description,
    );
  }
}