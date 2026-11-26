import 'package:app_fotos_drive/data/datasources/firestore_datasource.dart';
import 'package:app_fotos_drive/data/models/photo_comment_model.dart';
import 'package:app_fotos_drive/domain/entities/photo.dart';
import 'package:app_fotos_drive/domain/entities/photo_comment.dart';
import 'package:app_fotos_drive/domain/repositories/photo_repository.dart';

class PhotoRepositoryImpl implements PhotoRepository {
  final FirestoreDatasource firestoreDatasource;

  PhotoRepositoryImpl(this.firestoreDatasource);

  @override
  Future<void> addComment(String photoId, PhotoComment comment) {
    final commentModel = PhotoCommentModel(
      id: comment.id,
      photoId: comment.photoId,
      text: comment.text,
      authorName: comment.authorName,
      authorId: comment.authorId,
      createdAt: comment.createdAt,
    );
    return firestoreDatasource.addComment(photoId, commentModel);
  }

  @override
  Future<void> addTag(String photoId, String tag) {
    return firestoreDatasource.addTag(photoId, tag);
  }

  @override
  Future<void> deleteComment(
    String commentId,
    String photoId,
    String authorId,
  ) {
    return firestoreDatasource.deleteComment(commentId, photoId, authorId);
  }

  @override
  Future<List<Photo>> getAllPhotos() {
    return firestoreDatasource.getAllPhotos();
  }

  @override
  Future<List<PhotoComment>> getComments(String photoId) {
    return firestoreDatasource.getComments(photoId);
  }

  @override
  Future<Photo?> getPhotoById(String id) {
    return firestoreDatasource.getPhotoById(id);
  }

  @override
  Future<void> removeTag(String photoId, String tag) {
    return firestoreDatasource.removeTag(photoId, tag);
  }

  @override
  Future<void> updateCommentText(
    String commentId,
    String newText,
    String authorId,
    String photoId,
  ) {
    return firestoreDatasource.updateCommentText(
      commentId,
      newText,
      authorId,
      photoId,
    );
  }

  @override
  Future<void> updateDescription(String photoId, String description) {
    return firestoreDatasource.updateDescription(photoId, description);
  }

  @override
  Future<void> updateLocation(String photoId, String location) {
    return firestoreDatasource.updateLocation(photoId, location);
  }

  @override
  Future<void> updateYear(String photoId, int year) {
    return firestoreDatasource.updateYear(photoId, year);
  }

  @override
  Stream<List<PhotoComment>> watchComments(String photoId) {
    return firestoreDatasource.watchComments(photoId);
  }

  @override
  Stream<List<Photo>> watchPhotos() {
    return firestoreDatasource.watchPhotos();
  }

  @override
  Stream<Photo> watchPhotoById(String id) {
    return firestoreDatasource.watchPhotoById(id);
  }
}
