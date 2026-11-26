// lib/presentation/widgets/detail/photo_base_widget.dart

import 'package:app_fotos_drive/domain/entities/photo.dart';
import 'package:app_fotos_drive/presentation/widgets/photo_base.dart';
import 'package:flutter/material.dart';

class PhotoHeader extends StatelessWidget {
  final Photo photo;

  const PhotoHeader({super.key, required this.photo});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: Text(
              textAlign: TextAlign.right,
              photo.name,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
          Hero(
            tag: photo.id,
            child: PhotoBase(photo: photo),
          ),
        ],
      ),
    );
  }
}
