import 'package:flutter_test/flutter_test.dart';
import 'package:app_fotos_drive/data/models/photo_model.dart';

void main() {
  group('PhotoModel', () {
    test('fromFirestore parsea bien PhotoModel', () {
      final Map<String, dynamic> map = {
        'name': 'imagen.jpg',
        'description': '',
        'tags': [],
        'year': 2026,
        'location': '',
      };

      final model = PhotoModel.fromFirestore(map, '');

      //expect(model.id, '1AbCdeF123');
      expect(model.name, 'imagen.jpg');
      expect(model.year, 2026);
      expect(model.description, '');
      expect(model.location, '');
      expect(model.tags, isEmpty);
    });
  });
}
