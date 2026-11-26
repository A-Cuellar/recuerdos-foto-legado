import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;

import '../models/photo_comment_model.dart';
import '../models/photo_model.dart';

class FirestoreDatasource {
  final FirebaseFirestore firestore;
  FirestoreDatasource(this.firestore);

  CollectionReference<Map<String, dynamic>> get _photosCol =>
      firestore.collection('fotos');

  // --- FOTOS ---

  Future<List<PhotoModel>> getAllPhotos() async {
    final snapshot = await _photosCol.get();
    return snapshot.docs.map((doc) {
      return PhotoModel.fromFirestore(doc.data(), doc.id);
    }).toList();
  }

  Future<PhotoModel?> getPhotoById(String id) async {
    final doc = await _photosCol.doc(id).get();
    if (doc.exists) {
      return PhotoModel.fromFirestore(doc.data()!, doc.id);
    } else {
      return null;
    }
  }

  Stream<List<PhotoModel>> watchPhotos() {
    return _photosCol.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return PhotoModel.fromFirestore(doc.data(), doc.id);
      }).toList();
    });
  }

  Stream<PhotoModel> watchPhotoById(String id) {
    return _photosCol
        .doc(id)
        .snapshots()
        .map((doc) => PhotoModel.fromFirestore(doc.data()!, doc.id));
  }

  Future<void> updateDescription(String photoId, String description) async {
    await _photosCol.doc(photoId).update({'description': description});
  }

  Future<void> updateYear(String photoId, int year) async {
    await _photosCol.doc(photoId).update({'year': year});
  }

  Future<void> updateLocation(String photoId, String location) async {
    await _photosCol.doc(photoId).update({'location': location});
  }

  Future<void> addTag(String photoId, String tag) async {
    await _photosCol.doc(photoId).update({
      'tags': FieldValue.arrayUnion([tag]),
    });
  }

  Future<void> removeTag(String photoId, String tag) async {
    await _photosCol.doc(photoId).update({
      'tags': FieldValue.arrayRemove([tag]),
    });
  }

  // --- COMENTARIOS ---

  CollectionReference<Map<String, dynamic>> _commentsCol(String photoId) =>
      _photosCol.doc(photoId).collection('comentarios');

  Future<List<PhotoCommentModel>> getComments(String photoId) async {
    final snapshot = await _commentsCol(photoId).orderBy('createdAt').get();
    return snapshot.docs.map((doc) {
      return PhotoCommentModel.fromFirestore(doc.data(), doc.id, photoId);
    }).toList();
  }

  Stream<List<PhotoCommentModel>> watchComments(String photoId) {
    return _commentsCol(photoId)
        .orderBy('createdAt')
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            return PhotoCommentModel.fromFirestore(doc.data(), doc.id, photoId);
          }).toList();
        });
  }

  Future<void> addComment(String photoId, PhotoCommentModel comment) async {
    await _commentsCol(photoId).add(comment.toFirestore());
  }

  Future<void> updateCommentText(
    String commentId,
    String newText,
    String authorId,
    String photoId,
  ) async {
    await _commentsCol(photoId).doc(commentId).update({'text': newText});
  }

  Future<void> deleteComment(
    String commentId,
    String photoId,
    String authorId,
  ) async {
    await _commentsCol(photoId).doc(commentId).delete();
  }

  Future<int> syncDriveWithFirestore({required String apiKey}) async {
    const folderId = String.fromEnvironment('DRIVE_FOLDER_ID');
    if (folderId.isEmpty) throw Exception('DRIVE_FOLDER_ID no definida');

    // 1. Listar Drive
    final url = Uri.parse(
      "https://www.googleapis.com/drive/v3/files?q='$folderId'+in+parents+and+trashed=false&fields=files(id,name,mimeType)&key=$apiKey&pageSize=100",
    );
    final response = await http.get(url);
    if (response.statusCode != 200) {
      throw Exception('Drive API error: ${response.body}');
    }
    final data = jsonDecode(response.body);
    final driveFiles = (data['files'] as List)
        .where((f) => (f['mimeType'] as String).startsWith('image/'))
        .toList();
    // 2. Listar Firestore existente
    final snapshot = await _photosCol.get();
    final existingIds = snapshot.docs.map((d) => d.id).toSet();
    // 3. Crear los que faltan
    int creados = 0;
    for (final file in driveFiles) {
      final String id = file['id'];
      if (existingIds.contains(id)) continue;
      await _photosCol.doc(id).set({
        'name': file['name'],
        'description': '',
        'tags': [],
        'year': DateTime.now().year,
        'location': '',
      });
      creados++;
    }
    return creados;
  }
}
