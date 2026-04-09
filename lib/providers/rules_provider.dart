import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/rules_model.dart';
import '../data/repositories/rules_repository.dart';
import 'task_provider.dart';

final rulesProvider = FutureProvider.autoDispose<RulesModel>((ref) async {
  final repo = ref.watch(rulesRepositoryProvider);
  return repo.getRules();
});
