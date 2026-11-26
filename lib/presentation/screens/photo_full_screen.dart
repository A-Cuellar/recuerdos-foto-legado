import 'package:app_fotos_drive/presentation/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:app_fotos_drive/domain/entities/photo.dart';
import 'package:gal/gal.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;

class PhotoFullScreen extends StatelessWidget {
  final Photo photo;

  const PhotoFullScreen({super.key, required this.photo});

  Future<void> _download(BuildContext context) async {
    try {
      final response = await http.get(Uri.parse(photo.url));

      // Guarda en galería con gal
      await Gal.putImageBytes(response.bodyBytes, name: photo.name);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Guardada en galería: ${photo.name}')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e - ¿Has dado permiso a fotos?')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundBlack,
      appBar: AppBar(
        title: Text(
          'Foto',
          style: GoogleFonts.cookie(
            color: AppTheme.seedColor,
            backgroundColor: AppTheme.backgroundBlack,
            fontSize: 32,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(
          color: Color(0xFFD4B878),
        ), // amarillo app
        actions: [
          IconButton(
            icon: const Icon(Icons.download, color: Color(0xFFD4B878)),
            onPressed: () => _download(context),
          ),
        ],
        //backgroundColor: AppTheme.backgroundBlack,
        //iconTheme: const IconThemeData(color: AppTheme.seedColor),
        //title: Text('Foto', style: const TextStyle(color: AppTheme.seedColor)),
      ),
      body: InteractiveViewer(
        panEnabled: true,
        minScale: 1.0,
        maxScale: 4.0,
        child: Center(
          child: Image.network(
            photo.url,
            fit: BoxFit.contain, // sigue contain para ver entera al inicio
            width: double.infinity,
            height: double.infinity,
          ),
        ),
      ),
    );
  }
}
