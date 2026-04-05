import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/repositories/map_repository.dart';
import 'auth_provider.dart';

final mapRepositoryProvider = Provider<MapRepository>((ref) {
  return MapRepository(ref.watch(dioClientProvider));
});

final centersProvider =
    FutureProvider.autoDispose<Map<String, dynamic>>((ref) async {
  final repo = ref.watch(mapRepositoryProvider);
  return repo.getCenters();
});