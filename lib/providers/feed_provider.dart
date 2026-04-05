import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/announcement_model.dart';
import '../data/repositories/feed_repository.dart';
import 'auth_provider.dart';

final feedRepositoryProvider = Provider<FeedRepository>((ref) {
  return FeedRepository(ref.watch(dioClientProvider));
});

final feedProvider =
    FutureProvider.autoDispose<List<AnnouncementModel>>((ref) async {
  final repo = ref.watch(feedRepositoryProvider);
  final list = await repo.getFeed();
  return list
      .map((j) => AnnouncementModel.fromJson(j as Map<String, dynamic>))
      .toList();
});
