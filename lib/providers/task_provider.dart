import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/task_model.dart';
import '../data/repositories/task_repository.dart';
import '../data/repositories/rules_repository.dart';
import 'auth_provider.dart';

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  return TaskRepository(ref.watch(dioClientProvider));
});

final rulesRepositoryProvider = Provider<RulesRepository>((ref) {
  return RulesRepository(ref.watch(dioClientProvider));
});

final myTasksProvider =
    FutureProvider.autoDispose<List<TaskModel>>((ref) async {
  final repo = ref.watch(taskRepositoryProvider);
  return repo.getMyTasks();
});

final taskDetailProvider =
    FutureProvider.autoDispose.family<TaskModel, String>(
  (ref, id) async {
    final repo = ref.watch(taskRepositoryProvider);
    return repo.getTaskById(id);
  },
);

// Enroll action notifier: confirm rules → enroll in campaign
class EnrollNotifier extends StateNotifier<AsyncValue<void>> {
  final TaskRepository _taskRepo;
  final RulesRepository _rulesRepo;

  EnrollNotifier(this._taskRepo, this._rulesRepo)
      : super(const AsyncValue.data(null));

  Future<bool> confirmAndEnroll(String campaignId) async {
    state = const AsyncValue.loading();
    try {
      await _rulesRepo.confirmRules();
      await _taskRepo.enrollTask(campaignId);
      state = const AsyncValue.data(null);
      return true;
    } catch (e, s) {
      state = AsyncValue.error(e, s);
      return false;
    }
  }

  void reset() => state = const AsyncValue.data(null);
}

final enrollNotifierProvider =
    StateNotifierProvider.autoDispose<EnrollNotifier, AsyncValue<void>>((ref) {
  return EnrollNotifier(
    ref.watch(taskRepositoryProvider),
    ref.watch(rulesRepositoryProvider),
  );
});