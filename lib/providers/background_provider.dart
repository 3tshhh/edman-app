import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/services/background_service.dart';
import 'auth_provider.dart';

final backgroundProvider = Provider<BackgroundService>((ref) {
  return ref.watch(backgroundServiceProvider);
});