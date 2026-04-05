import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/services/auth_service.dart';
import '../core/services/socket_service.dart';
import '../core/services/location_service.dart';
import '../core/services/notification_service.dart';
import '../core/services/background_service.dart';
import '../core/network/dio_client.dart';
import '../core/router/app_router.dart';
import '../data/models/volunteer_model.dart';
import '../data/repositories/auth_repository.dart';
import '../data/repositories/volunteer_repository.dart';

// Core service providers
final authServiceProvider = Provider<AuthService>((_) => AuthService());
final socketServiceProvider = Provider<SocketService>((_) => SocketService());
final locationServiceProvider =
    Provider<LocationService>((_) => LocationService());
final notificationServiceProvider =
    Provider<NotificationService>((_) => NotificationService());
final backgroundServiceProvider =
    Provider<BackgroundService>((_) => BackgroundService());

// Network
final dioClientProvider = Provider<DioClient>((ref) {
  final authService = ref.watch(authServiceProvider);
  return DioClient(authService, navigatorKey: rootNavigatorKey);
});

// Repositories
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(ref.watch(dioClientProvider));
});

final volunteerRepositoryProvider = Provider<VolunteerRepository>((ref) {
  return VolunteerRepository(ref.watch(dioClientProvider));
});

final volunteerProfileProvider =
    FutureProvider.autoDispose<VolunteerModel>((ref) async {
  final repo = ref.watch(volunteerRepositoryProvider);
  final data = await repo.getMe();
  return VolunteerModel.fromJson(data);
});