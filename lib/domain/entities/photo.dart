import 'package:flutter/foundation.dart';

@immutable
class Photo {
  final String id;
  final String name;
  final String description;
  final List<String> tags;
  final int year;
  final String location;

  Photo({
    required this.id,
    required this.name,
    required this.description,
    required List<String> tags,
    required this.year,
    required this.location,
  }) : tags = List.unmodifiable(tags);

  String get url => 'https://lh3.googleusercontent.com/d/$id';

  Photo copyWith({
    String? description,
    List<String>? tags,
    int? year,
    String? location,
  }) {
    return Photo(
      id: id,
      name: name,
      description: description ?? this.description,
      tags: tags ?? this.tags,
      year: year ?? this.year,
      location: location ?? this.location,
    );
  }

  @override
  String toString() {
    return 'Photo{id: $id, name: $name, description: $description, tags: $tags, year: $year, location: $location, url: $url}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Photo &&
        other.id == id &&
        other.name == name &&
        other.description == description &&
        listEquals(other.tags, tags) &&
        other.year == year &&
        other.location == location;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        description.hashCode ^
        Object.hashAll(tags) ^
        year.hashCode ^
        location.hashCode;
  }
}
