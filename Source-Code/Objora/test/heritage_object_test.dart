import 'package:flutter_test/flutter_test.dart';
import 'package:objora/models/heritage_object.dart';

void main() {
  group('HeritageObject', () {
    test('fromAsset creates object with correct fields', () {
      final object = HeritageObject.fromAsset(
        id: '1',
        name: 'Test Object',
        category: 'Archaeology',
        origin: 'Test Civilization',
        historicalPeriod: 'Test Period',
        material: 'Test Material',
        location: 'Test Location',
        imagePath: 'assets/test.png',
        description: 'A test description',
      );

      expect(object.id, '1');
      expect(object.name, 'Test Object');
      expect(object.category, 'Archaeology');
      expect(object.origin, 'Test Civilization');
      expect(object.historicalPeriod, 'Test Period');
      expect(object.material, 'Test Material');
      expect(object.location, 'Test Location');
      expect(object.isNetworkImage, false);
      expect(object.description, 'A test description');
    });

    test('fromNetwork creates object with correct fields', () {
      final object = HeritageObject.fromNetwork(
        id: '2',
        name: 'Network Object',
        category: 'Mosaic',
        origin: 'Test Origin',
        historicalPeriod: 'Test Era',
        material: 'Test Material',
        location: 'Test Location',
        imageUrl: 'https://example.com/object.jpg',
        description: 'A network test',
      );

      expect(object.id, '2');
      expect(object.name, 'Network Object');
      expect(object.category, 'Mosaic');
      expect(object.origin, 'Test Origin');
      expect(object.historicalPeriod, 'Test Era');
      expect(object.material, 'Test Material');
      expect(object.location, 'Test Location');
      expect(object.isNetworkImage, true);
      expect(object.description, 'A network test');
    });

    test('copyWith preserves all fields', () {
      final original = HeritageObject.fromAsset(
        id: '1',
        name: 'Original',
        category: 'Archaeology',
        origin: 'Origin',
        historicalPeriod: 'Period',
        material: 'Material',
        location: 'Location',
        imagePath: 'assets/test.png',
        description: 'Description',
      );

      final copied = original.copyWith(
        name: 'Copied',
      );

      expect(copied.id, '1');
      expect(copied.name, 'Copied');
      expect(copied.category, 'Archaeology'); // unchanged
      expect(copied.origin, 'Origin'); // unchanged
      expect(copied.historicalPeriod, 'Period'); // unchanged
      expect(copied.material, 'Material'); // unchanged
      expect(copied.location, 'Location'); // unchanged
      expect(copied.isNetworkImage, false); // unchanged
      expect(copied.description, 'Description'); // unchanged
    });
  });
}