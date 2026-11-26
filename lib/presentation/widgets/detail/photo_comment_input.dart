import 'package:app_fotos_drive/data/models/photo_comment_model.dart';
import 'package:app_fotos_drive/presentation/providers/photo_providers.dart';
import 'package:app_fotos_drive/presentation/theme/app_theme.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PhotoCommentInput extends ConsumerWidget {
  const PhotoCommentInput({super.key, required this.photoId});

  final String photoId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userName = ref.read(userNameProvider);
    final commentCtrl = TextEditingController(text: '');

    return SafeArea(
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                textCapitalization: TextCapitalization.sentences,
                keyboardType: TextInputType.multiline,
                controller: commentCtrl,
                decoration: InputDecoration(
                  hintText: 'Añadir comentario...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            CircleAvatar(
              backgroundColor: AppTheme.seedColor,
              child: IconButton(
                icon: const Icon(
                  Icons.send,
                  color: Color.fromARGB(255, 255, 255, 255),
                  size: 18,
                ),
                onPressed: () async {
                  final text = commentCtrl.text.trim();
                  if (text.isEmpty) return;
                  final uid = FirebaseAuth.instance.currentUser!.uid;
                  final photoCommentModel = PhotoCommentModel(
                    id: '',
                    photoId: photoId,
                    text: text,
                    authorName: userName,
                    authorId: uid,
                    createdAt: DateTime.now(),
                  );
                  await ref
                      .read(firestoreDatasourceProvider)
                      .addComment(photoId, photoCommentModel);
                  commentCtrl.clear();
                  FocusManager.instance.primaryFocus?.unfocus();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
