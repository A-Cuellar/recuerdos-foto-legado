import 'package:app_fotos_drive/presentation/providers/photo_providers.dart';
import 'package:app_fotos_drive/presentation/theme/app_theme.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PhotoCommentsSection extends ConsumerWidget {
  final String photoId;
  const PhotoCommentsSection({super.key, required this.photoId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final commentStream = ref.watch(commentStreamProvider(photoId));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.chat, color: AppTheme.seedColor),
            SizedBox(width: 10),
            Text(
              'Comentarios',
              style: TextStyle(
                color: AppTheme.seedColor,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        commentStream.when(
          data: (comments) {
            if (comments.isEmpty) {
              return const Text('Aún no hay comentarios');
            }
            return Column(
              children: comments.map((c) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppTheme.fieldGrey,

                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 18,
                          backgroundColor: _avatarColor(c.authorId),
                          child: Text(
                            c.authorName.isNotEmpty
                                ? c.authorName[0].toUpperCase()
                                : '?',
                            style: const TextStyle(
                              color: Color.fromARGB(255, 255, 255, 255),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          //child: Text(userName[0].toUpperCase()),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                c.authorName,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: AppTheme.seedColor,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(c.text),
                            ],
                          ),
                        ),
                        if (c.authorId ==
                            FirebaseAuth.instance.currentUser?.uid)
                          IconButton(
                            icon: const Icon(Icons.delete_forever),
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: const Text('¿Borrar comentario?'),
                                  content: Text('Se borrará: "${c.text}"'),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(context), // Cancelar
                                      child: const Text('Cancelar'),
                                    ),
                                    ElevatedButton(
                                      onPressed: () {
                                        ref
                                            .read(firestoreDatasourceProvider)
                                            .deleteComment(
                                              c.id,
                                              photoId,
                                              c.authorId,
                                            );

                                        Navigator.pop(context);
                                      },
                                      child: const Text(
                                        'Borrar',
                                        style: TextStyle(color: Colors.red),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, s) => Text('Error: $e'),
        ),
      ],
    );
  }
}

Color _avatarColor(String authorId) {
  final hash = authorId.hashCode;
  final hue = (hash.abs() % 360).toDouble();
  return HSLColor.fromAHSL(1, hue, 0.5, 0.6).toColor();
}
