import 'package:app_fotos_drive/domain/entities/photo_comment.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PhotoCommentModel extends PhotoComment {
  const PhotoCommentModel({
    required super.id,
    required super.photoId,
    required super.text,
    required super.authorName,
    required super.authorId,
    required super.createdAt,
  });

  factory PhotoCommentModel.fromFirestore(
    Map<String, dynamic> data,
    String docId,
    String photoId,
  ) {
    return PhotoCommentModel(
      id: docId,
      photoId: photoId,
      text: data['text'] as String? ?? '',
      authorName: data['authorName'] as String? ?? 'Anónimo',
      authorId: data['authorId'] as String? ?? '',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'text': text,
      'authorName': authorName,
      'authorId': authorId,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  PhotoComment toDomain() {
    return PhotoComment(
      id: id,
      photoId: photoId,
      text: text,
      authorId: authorId,
      authorName: authorName,
      createdAt: createdAt,
    );
  }
}
