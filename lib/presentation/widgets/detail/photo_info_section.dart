import 'package:app_fotos_drive/domain/entities/photo.dart';
import 'package:app_fotos_drive/domain/entities/photo_comment.dart';
import 'package:app_fotos_drive/presentation/providers/photo_providers.dart';
import 'package:app_fotos_drive/presentation/theme/app_theme.dart';
import 'package:app_fotos_drive/presentation/widgets/detail/photo_comments_section.dart';
import 'package:app_fotos_drive/presentation/widgets/editable_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'photo_tags.dart';

class PhotoInfoSection extends ConsumerWidget {
  const PhotoInfoSection({
    super.key,
    required this.photo,
    required this.locationCtrl,
    required this.yearCtrl,
    required this.descCtrl,
    required this.commentStream,
  });

  final Photo photo;
  final TextEditingController locationCtrl;
  final TextEditingController yearCtrl;
  final TextEditingController descCtrl;
  final AsyncValue<List<PhotoComment>> commentStream;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Expanded(
              flex: 2,
              child: Text(
                'Lugar',
                style: TextStyle(
                  color: AppTheme.seedColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(width: 4),
            Expanded(
              flex: 1,
              child: Text(
                'Año',
                style: TextStyle(
                  color: AppTheme.seedColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              flex: 2,
              child: EditableField(
                label: 'Lugar',
                value: photo.location,
                onEdit: () {
                  locationCtrl.text = photo.location;
                  _showEditDialog(
                    context: context,
                    label: 'Lugar',
                    controller: locationCtrl,
                    onSave: (newValue) => ref
                        .read(firestoreDatasourceProvider)
                        .updateLocation(photo.id, newValue),
                  );
                },
              ),
            ),
            const SizedBox(width: 4),
            Expanded(
              flex: 1,
              child: EditableField(
                label: 'Año',
                value: photo.year.toString(),
                onEdit: () {
                  yearCtrl.text = photo.year.toString();
                  _showEditDialog(
                    context: context,
                    label: 'Año',
                    controller: yearCtrl,
                    onSave: (newValue) => ref
                        .read(firestoreDatasourceProvider)
                        .updateYear(
                          photo.id,
                          int.tryParse(newValue) ?? photo.year,
                        ),
                  );
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Descripción',
            style: TextStyle(
              color: AppTheme.seedColor,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 4),
        EditableField(
          label: 'Descripción',
          value: photo.description,
          onEdit: () {
            descCtrl.text = photo.description;
            _showEditDialog(
              context: context,
              label: 'Descripción',
              controller: descCtrl,
              onSave: (newValue) => ref
                  .read(firestoreDatasourceProvider)
                  .updateDescription(photo.id, newValue),
            );
          },
        ),
        const SizedBox(height: 8),
        photoTags(photo, ref, context),
        const SizedBox(height: 16),

        PhotoCommentsSection(photoId: photo.id),

        const SizedBox(height: 100),
      ],
    );
  }
}

void _showEditDialog({
  required String label,
  required TextEditingController controller,
  required Function(String) onSave,
  required BuildContext context,
}) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text('Editar $label'),

      content: SingleChildScrollView(
        child: TextField(
          magnifierConfiguration: TextMagnifierConfiguration.disabled,
          controller: controller,
          maxLines: label == 'Descripción'
              ? null
              : 1, // null = todas las líneas
          minLines: label == 'Descripción' ? 3 : 1,
          autofocus: true,
          decoration: InputDecoration(hintText: 'Nuevo $label'),
          textCapitalization: TextCapitalization.sentences,
          keyboardType: label == 'Año'
              ? TextInputType.number
              : TextInputType.text,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: () {
            onSave(controller.text);
            Navigator.pop(context);
          },
          child: const Text('Guardar'),
        ),
      ],
    ),
  );
}
