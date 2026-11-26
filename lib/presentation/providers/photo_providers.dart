import 'package:app_fotos_drive/domain/entities/photo_comment.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/datasources/firestore_datasource.dart';
import '../../data/repositories_impl/photo_repository_impl.dart';
import '../../domain/repositories/photo_repository.dart';
import '../../domain/entities/photo.dart';

// 1. Firestore instance
final firestoreProvider = Provider((ref) => FirebaseFirestore.instance);

// 2. Datasource
final firestoreDatasourceProvider = Provider((ref) {
  final firestore = ref.watch(firestoreProvider);
  return FirestoreDatasource(firestore);
});

// 3. Repository
final photoRepositoryProvider = Provider<PhotoRepository>((ref) {
  final datasource = ref.watch(firestoreDatasourceProvider);
  return PhotoRepositoryImpl(datasource);
});

// 4. Stream de fotos en tiempo real
final photosStreamProvider = StreamProvider<List<Photo>>((ref) {
  final repo = ref.watch(photoRepositoryProvider);
  return repo.watchPhotos();
});

// 5. Stream de foto por ID en tiempo real
final photoByIdStreamProvider = StreamProvider.family<Photo, String>((ref, id) {
  final repo = ref.watch(photoRepositoryProvider);
  return repo.watchPhotoById(id);
});

// 6. Auto sincronización con firestore y Google Drive
final driveSyncProvider = FutureProvider<int>((ref) async {
  final datasource = ref.read(firestoreDatasourceProvider);
  const driveApiKey = String.fromEnvironment('DRIVE_API_KEY');
  if (driveApiKey.isEmpty) throw Exception('DRIVE_API_KEY no definida');
  return await datasource.syncDriveWithFirestore(apiKey: driveApiKey);
});

final commentStreamProvider = StreamProvider.family<List<PhotoComment>, String>(
  (ref, id) {
    final ds = ref.watch(firestoreDatasourceProvider);
    return ds
        .watchComments(id)
        .map((models) => models.map((m) => m.toDomain()).toList());
  },
);

// Provider para el texto de búsqueda con la nueva API
class SearchQueryNotifier extends Notifier<String> {
  @override
  String build() => '';

  void setQuery(String query) => state = query;
  void clear() => state = '';
}

final searchQueryProvider = NotifierProvider<SearchQueryNotifier, String>(() {
  return SearchQueryNotifier();
});

final filteredPhotosProvider = Provider<List<Photo>>((ref) {
  final photosAsync = ref.watch(photosStreamProvider);
  final query = ref.watch(searchQueryProvider).toLowerCase();

  return photosAsync.when(
    data: (photos) {
      if (query.isEmpty) return photos;
      return photos.where((p) {
        return p.name.toLowerCase().contains(query) ||
            p.description.toLowerCase().contains(query) ||
            p.location.toLowerCase().contains(query) ||
            p.year.toString().contains(query) ||
            p.tags.any((tag) => tag.toLowerCase().contains(query));
      }).toList();
    },
    loading: () => [],
    error: (_, _) => [],
  );
});

class UserNameNotifier extends Notifier<String> {
  @override
  String build() {
    return ''; // al principio vacío
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('userName') ?? '';
    state = saved;
  }

  Future<void> setName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userName', name);
    state = name;
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('userName');
    state = '';
  }
}

final userNameProvider = NotifierProvider<UserNameNotifier, String>(() {
  return UserNameNotifier();
});
