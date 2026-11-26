import 'package:app_fotos_drive/domain/entities/photo.dart';
import 'package:app_fotos_drive/domain/entities/photo_comment.dart';

abstract class PhotoRepository {
  // Bloque lectura de fotos y comentarios
  Future<List<Photo>> getAllPhotos();
  Future<Photo?> getPhotoById(String id);
  Stream<List<Photo>> watchPhotos();
  Stream<Photo> watchPhotoById(String id);
  // Edición colaborativa (cualquiera puede)
  Future<void> updateDescription(String photoId, String description);
  Future<void> updateYear(String photoId, int year);
  Future<void> updateLocation(String photoId, String location);
  Future<void> addTag(String photoId, String tag);
  Future<void> removeTag(String photoId, String tag);
  // Comentarios
  Future<List<PhotoComment>> getComments(String photoId);
  Stream<List<PhotoComment>> watchComments(String photoId);
  Future<void> addComment(String photoId, PhotoComment comment);
  Future<void> updateCommentText(
    String commentId,
    String newText,
    String authorId,
    String photoId,
  );
  Future<void> deleteComment(String commentId, String photoId, String authorId);
}
