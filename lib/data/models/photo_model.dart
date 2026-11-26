import 'package:app_fotos_drive/domain/entities/photo.dart';

class PhotoModel extends Photo {
  PhotoModel({
    required super.id,
    required super.name,
    required super.description,
    required super.tags,
    required super.year,
    required super.location,
  });

  factory PhotoModel.fromFirestore(Map<String, dynamic> data, String docId) {
    return PhotoModel(
      id: docId,
      name: data['name'] as String? ?? '',
      description: data['description'] as String? ?? '',
      tags: List<String>.from(data['tags'] as List? ?? []),
      year: data['year'] as int? ?? DateTime.now().year,
      location: data['location'] as String? ?? '',
    );
  }
}
