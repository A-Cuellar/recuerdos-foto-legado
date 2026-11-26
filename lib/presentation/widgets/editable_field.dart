import 'package:app_fotos_drive/presentation/theme/app_theme.dart';
import 'package:flutter/material.dart';

class EditableField extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback onEdit;

  const EditableField({
    super.key,
    required this.label,
    required this.value,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final isDescription =
        label.toLowerCase() == 'descripción' ||
        label.toLowerCase() == 'descripcion' ||
        label.toLowerCase() == 'editar descripción';
    final maxLines = isDescription ? 2 : 1;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.fieldGrey,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.fieldGrey, width: 1),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              maxLines: maxLines,
              overflow: TextOverflow.ellipsis,
              value.isEmpty ? 'Sin $label' : value,
              style: const TextStyle(fontSize: 14),
            ),
          ),
          const SizedBox(width: 8),
          InkWell(
            onTap: onEdit,
            child: const Icon(Icons.edit, size: 18, color: AppTheme.seedColor),
          ),
        ],
      ),
    );
  }
}
