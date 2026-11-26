import 'package:app_fotos_drive/data/models/photo_comment_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('PhotoComments', () {
    test('PhotoComment parsea fromFirestore correctamente', () {
      const String docid = '123';
      const String photoid = 'ABC123';
      final Map<String, dynamic> maps = {
        'text': 'comentario',
        'authorName': null,
        'authorId': '',
        'createdAt': Timestamp.now(),
      };

      final comment = PhotoCommentModel.fromFirestore(maps, docid, photoid);

      expect(comment.authorName, 'Anónimo');
      expect(comment.id, '123');
      expect(comment.photoId, 'ABC123');
      expect(comment.authorId, '');
    });
  });
}
