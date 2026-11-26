import 'package:app_fotos_drive/domain/entities/photo.dart';
import 'package:app_fotos_drive/presentation/providers/photo_providers.dart';
import 'package:app_fotos_drive/presentation/theme/app_theme.dart';
import 'package:app_fotos_drive/presentation/widgets/detail/photo_comment_input.dart';
import 'package:app_fotos_drive/presentation/widgets/detail/photo_header.dart';
import 'package:app_fotos_drive/presentation/widgets/detail/photo_info_section.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class PhotoDetailScreen extends ConsumerStatefulWidget {
  final Photo photo;

  const PhotoDetailScreen({super.key, required this.photo});

  @override
  ConsumerState<PhotoDetailScreen> createState() => _PhotoDetailScreenState();
}

class _PhotoDetailScreenState extends ConsumerState<PhotoDetailScreen> {
  late TextEditingController locationCtrl;
  late TextEditingController yearCtrl;
  late TextEditingController descCtrl;

  @override
  void initState() {
    super.initState();
    locationCtrl = TextEditingController(text: widget.photo.location);
    yearCtrl = TextEditingController(text: widget.photo.year.toString());
    descCtrl = TextEditingController(text: widget.photo.description);
    FirebaseAuth.instance.signInAnonymously();
  }

  @override
  void dispose() {
    locationCtrl.dispose();
    yearCtrl.dispose();
    descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final photoStream = ref.watch(photoByIdStreamProvider(widget.photo.id));
    final commentStream = ref.watch(commentStreamProvider(widget.photo.id));

    return photoStream.when(
      data: (photo) => Scaffold(
        appBar: AppBar(
          title: Text(
            'Detalle',
            style: GoogleFonts.cookie(
              color: AppTheme.seedColor,
              backgroundColor: AppTheme.backgroundBlack,
              fontSize: 32,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        resizeToAvoidBottomInset: true,
        body: Column(
          children: [
            PhotoHeader(photo: photo),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: PhotoInfoSection(
                  photo: photo,
                  locationCtrl: locationCtrl,
                  //ref: ref,
                  yearCtrl: yearCtrl,
                  descCtrl: descCtrl,
                  commentStream: commentStream,
                ),
              ),
            ),
            PhotoCommentInput(photoId: photo.id),
          ],
        ),
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(child: Text('Error: $error')),
    );
  }
}
