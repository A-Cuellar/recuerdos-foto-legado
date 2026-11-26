import 'package:app_fotos_drive/presentation/screens/photo_detail_screen.dart';
import 'package:app_fotos_drive/presentation/theme/app_theme.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../providers/photo_providers.dart';

class PhotoListScreen extends ConsumerStatefulWidget {
  const PhotoListScreen({super.key});

  @override
  ConsumerState<PhotoListScreen> createState() => _PhotoListScreenState();
}

class _PhotoListScreenState extends ConsumerState<PhotoListScreen> {
  late final TextEditingController _searchController;
  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _loadUserName();
  }

  Future<void> _loadUserName() async {
    await ref.read(userNameProvider.notifier).load();
    if (!mounted) return;
    if (ref.read(userNameProvider).isEmpty) {
      _askUserName();
    }
  }

  Future<void> _askUserName() async {
    final currentName = ref.read(userNameProvider);
    final controller = TextEditingController(text: currentName);
    final name = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('¿Cómo te llamas?'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.text,
          textCapitalization: TextCapitalization.sentences,
          autofocus: true,
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Guardar'),
          ),
        ],
      ),
    );

    if (name != null && name.isNotEmpty) {
      await ref.read(userNameProvider.notifier).setName(name);
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AsyncValue<int>>(driveSyncProvider, (previous, next) {
      next.whenData((creados) {
        if (creados > 0) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('SYNC: $creados fotos nuevas sincronizadas.'),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('SYNC: No hay fotos nuevas para sincronizar.'),
            ),
          );
        }
      });
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Recuerdos foto legado',
          style: GoogleFonts.cookie(
            color: AppTheme.seedColor,
            fontSize: 28,
            fontWeight: FontWeight.w600,
          ),
          //style: TextStyle(color: AppTheme.seedColor),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.person,
              color: Theme.of(context).colorScheme.primary,
            ),
            onPressed: () => _askUserName(),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              autofocus: false,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                suffixIcon: ref.watch(searchQueryProvider).isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          ref.read(searchQueryProvider.notifier).clear();
                          FocusManager.instance.primaryFocus?.unfocus();
                        },
                      )
                    : null,
                hintText: 'Buscar...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onChanged: (value) {
                ref.read(searchQueryProvider.notifier).setQuery(value);
              },
            ),
          ),

          Expanded(
            child: Builder(
              builder: (context) {
                final photos = ref.watch(filteredPhotosProvider);
                final query = ref.watch(searchQueryProvider);

                if (photos.isEmpty && query.isNotEmpty) {
                  return Center(child: Text('No hay fotos para "$query"'));
                }
                if (photos.isEmpty) {
                  return const Center(child: Text('No hay fotos'));
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(8),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: photos.length,
                  itemBuilder: (context, index) {
                    final photo = photos[index];
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  PhotoDetailScreen(photo: photo),
                            ),
                          );
                        },
                        child: Hero(
                          tag: photo.id,
                          //child: Image.network(photo.url, fit: BoxFit.cover),

                          child: CachedNetworkImage(
                            imageUrl: photo.url,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => const Center(
                              child: CircularProgressIndicator(),
                            ),
                            errorWidget: (context, url, error) =>
                                const Icon(Icons.error),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
