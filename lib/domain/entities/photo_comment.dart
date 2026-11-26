import 'package:flutter/foundation.dart';

@immutable
class PhotoComment {
  final String id;
  final String photoId;
  final String text;
  final String authorName;
  final String authorId;
  final DateTime createdAt;

  const PhotoComment({
    required this.id,
    required this.photoId,
    required this.text,
    required this.authorName,
    required this.authorId,
    required this.createdAt,
  });

  @override
  String toString() {
    return 'PhotoComment{id: $id, photoId: $photoId, text: $text, authorName: $authorName, createdAt: $createdAt}';
  }

  PhotoComment copyWith({String? text}) {
    return PhotoComment(
      id: id,
      photoId: photoId,
      text: text ?? this.text,
      authorName: authorName,
      authorId: authorId,
      createdAt: createdAt,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is PhotoComment &&
            other.id == id &&
            other.photoId == photoId &&
            other.text == text &&
            other.authorName == authorName &&
            other.authorId == authorId &&
            other.createdAt == createdAt);
  }

  @override
  int get hashCode {
    return id.hashCode ^
        photoId.hashCode ^
        text.hashCode ^
        authorName.hashCode ^
        authorId.hashCode ^
        createdAt.hashCode;
  }
}
