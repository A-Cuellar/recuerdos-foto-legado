import 'package:app_fotos_drive/domain/entities/photo.dart';
import 'package:app_fotos_drive/presentation/providers/photo_providers.dart';
import 'package:app_fotos_drive/presentation/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PhotoTags extends ConsumerWidget {
  const PhotoTags({super.key, required this.photo});

  final Photo photo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (photo.tags.isEmpty) {
      // Si no hay tags, solo muestra el botón + a la derecha
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.tag, color: AppTheme.seedColor),
              SizedBox(width: 10),
              Text(
                'Tags',
                style: TextStyle(
                  color: AppTheme.seedColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          Row(
            children: [
              const Expanded(child: Text('Aún no hay etiquetas')),
              _buildAddButton(photo, context, ref),
            ],
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.tag, color: AppTheme.seedColor),
        const SizedBox(width: 10),
        const Text(
          'Tags',
          style: TextStyle(
            color: AppTheme.seedColor,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tags a la izquierda
            Expanded(
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: photo.tags
                    .map(
                      (tag) => Chip(
                        label: Text(
                          tag,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                        backgroundColor: const Color.fromARGB(
                          255,
                          145,
                          146,
                          147,
                        ),
                        // Estilo cápsula medicina
                        shape: const StadiumBorder(), // bordes muy redondeados
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 0,
                        ),
                        materialTapTargetSize:
                            MaterialTapTargetSize.shrinkWrap, // más ajustado
                        visualDensity: VisualDensity.compact, // más compacto
                        deleteIcon: const Icon(
                          Icons.close,
                          size: 14,
                          color: Colors.white70,
                        ),
                        onDeleted: () => ref
                            .read(firestoreDatasourceProvider)
                            .removeTag(photo.id, tag),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(width: 8),
            // Botón + redondo a la derecha
            _buildAddButton(photo, context, ref),
          ],
        ),
      ],
    );
  }
}

Widget _buildAddButton(Photo photo, BuildContext context, WidgetRef ref) {
  return InkWell(
    onTap: () {
      _showAddTagDialog(photo, context, ref);
    },
    borderRadius: BorderRadius.circular(20),
    child: Container(
      width: 38,
      height: 38,
      decoration: const BoxDecoration(
        color: AppTheme.seedColor,
        shape: BoxShape.circle, // redondo perfecto
      ),
      child: const Icon(Icons.add, color: Colors.white, size: 18),
    ),
  );
}

void _showAddTagDialog(Photo photo, BuildContext context, WidgetRef ref) {
  final tagController = TextEditingController();
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Añadir etiqueta'),
      content: TextField(
        controller: tagController,
        autofocus: true,
        keyboardType: TextInputType.text,
        textCapitalization: TextCapitalization.sentences,
      ),

      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: () {
            final tag = tagController.text.trim().toLowerCase();
            if (tag.isNotEmpty) {
              ref.read(firestoreDatasourceProvider).addTag(photo.id, tag);
            }
            Navigator.pop(context);
          },
          child: const Text('Guardar'),
        ),
      ],
    ),
  );
}
