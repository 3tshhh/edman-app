import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/models/task_model.dart';
import '../data/repositories/map_repository.dart';
import 'auth_provider.dart';
import 'session_provider.dart';
import 'task_provider.dart';

final mapRepositoryProvider = Provider<MapRepository>((ref) {
  return MapRepository(ref.watch(dioClientProvider));
});

/// Open tasks that have a valid place, plus the active session's campaign.
final mapTasksProvider =
    FutureProvider.autoDispose<List<TaskModel>>((ref) async {
  final tasks = await ref.watch(myTasksProvider.future);
  final openTasks = tasks
      .where((t) =>
          (t.status.toLowerCase() == 'open' ||
              t.status.toLowerCase() == 'full') &&
          t.place != null &&
          (t.place!.lat != 0 || t.place!.lng != 0))
      .toList();

  // Include the active session's campaign so its pin stays on the map
  final activeSession = await ref.watch(activeSessionProvider.future);
  if (activeSession?.task != null &&
      activeSession!.task!.place != null &&
      !openTasks.any((t) => t.id == activeSession.task!.id)) {
    openTasks.add(activeSession.task!);
  }

  return openTasks;
});

/// Which task pin is currently selected (drives bottom sheet)
final selectedTaskProvider =
    StateProvider.autoDispose<TaskModel?>((ref) => null);
