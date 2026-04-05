import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/repositories/performance_repository.dart';
import 'auth_provider.dart';

final performanceRepositoryProvider = Provider<PerformanceRepository>((ref) {
  return PerformanceRepository(ref.watch(dioClientProvider));
});

final myPerformanceProvider =
    FutureProvider.autoDispose<Map<String, dynamic>>((ref) async {
  final repo = ref.watch(performanceRepositoryProvider);
  return repo.getMyPerformance();
});

final leaderboardProvider = FutureProvider.autoDispose
    .family<Map<String, dynamic>, String?>((ref, sortBy) async {
  final repo = ref.watch(performanceRepositoryProvider);
  return repo.getLeaderboard(sortBy: sortBy);
});