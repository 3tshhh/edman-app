import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/repositories/session_repository.dart';
import 'auth_provider.dart';

final sessionRepositoryProvider = Provider<SessionRepository>((ref) {
  return SessionRepository(ref.watch(dioClientProvider));
});

final activeSessionProvider =
    FutureProvider.autoDispose<Map<String, dynamic>?>((ref) async {
  final repo = ref.watch(sessionRepositoryProvider);
  return repo.getActiveSession();
});