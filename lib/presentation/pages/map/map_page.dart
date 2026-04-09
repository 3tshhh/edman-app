import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../data/models/task_model.dart';
import '../../../providers/location_socket_provider.dart';
import '../../../providers/map_provider.dart';
import '../../../providers/session_provider.dart';
import '../../map/live_location_dot.dart';
import '../../map/map_place_bottom_sheet.dart';
import '../../map/task_map_pin.dart';

const _kCairo = LatLng(30.0444, 31.2357);

class MapPage extends ConsumerStatefulWidget {
  const MapPage({super.key});

  @override
  ConsumerState<MapPage> createState() => _MapPageState();
}

class _MapPageState extends ConsumerState<MapPage> {
  final _mapController = MapController();
  bool _initialCentered = false;
  bool _permissionWarningShown = false;

  @override
  Widget build(BuildContext context) {
    final tasksAsync = ref.watch(mapTasksProvider);
    final activeSessionAsync = ref.watch(activeSessionProvider);
    final selectedTask = ref.watch(selectedTaskProvider);

    // Read live location (socket lifecycle is managed by the nav shell)
    final volLatLng = ref.watch(locationSocketProvider);

    // Center map on volunteer location once
    if (volLatLng != null && !_initialCentered) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _mapController.move(volLatLng, 15);
      });
      _initialCentered = true;
    }

    // Show warning once if location is null after provider has had time to init
    if (volLatLng == null && !_permissionWarningShown) {
      // Delay to give the provider time to get GPS
      Future.delayed(const Duration(seconds: 3), () {
        if (!mounted) return;
        final loc = ref.read(locationSocketProvider);
        if (loc == null && !_permissionWarningShown) {
          _permissionWarningShown = true;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(AppStrings.enableLocation),
              backgroundColor: AppColors.statusWait,
              duration: const Duration(seconds: 3),
            ),
          );
        }
      });
    }

    final activeTaskId = activeSessionAsync.valueOrNull?.task?.id;

    return Scaffold(
      backgroundColor: AppColors.bgApp,
      body: Stack(
        children: [
          // Map
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: volLatLng ?? _kCairo,
              initialZoom: 13,
              onTap: (_, __) =>
                  ref.read(selectedTaskProvider.notifier).state = null,
            ),
            children: [
              TileLayer(
                urlTemplate:
                    'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.efada.egsolutions',
              ),

              // Campaign markers
              tasksAsync.when(
                loading: () => const MarkerLayer(markers: []),
                error: (_, __) => const MarkerLayer(markers: []),
                data: (tasks) => MarkerLayer(
                  markers: _buildTaskMarkers(tasks, activeTaskId),
                ),
              ),

              // Volunteer location (updates live every 15s)
              if (volLatLng != null)
                MarkerLayer(
                  markers: [
                    Marker(
                      point: volLatLng,
                      width: 32,
                      height: 32,
                      child: const LiveLocationDot(),
                    ),
                  ],
                ),
            ],
          ),

          // Top title chip
          Positioned(
            top: MediaQuery.of(context).padding.top + 12,
            right: 16,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.bgCard,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                'الخريطة',
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // My location FAB
          Positioned(
            bottom: selectedTask != null ? 280 : 24,
            left: 16,
            child: FloatingActionButton.small(
              heroTag: 'map_locate',
              backgroundColor: AppColors.bgCard,
              onPressed: _goToMyLocation,
              child: const Icon(Icons.my_location,
                  color: AppColors.brand, size: 20),
            ),
          ),

          // Bottom sheet when a pin is selected
          if (selectedTask != null)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: MapPlaceBottomSheet(task: selectedTask),
            ),
        ],
      ),
    );
  }

  Future<void> _goToMyLocation() async {
    final notifier = ref.read(locationSocketProvider.notifier);
    final loc = await notifier.refreshLocation();

    if (!mounted) return;

    if (loc != null) {
      _mapController.move(loc, 16);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppStrings.enableLocation),
          backgroundColor: AppColors.statusWait,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  List<Marker> _buildTaskMarkers(
      List<TaskModel> tasks, String? activeTaskId) {
    final seen = <String>{};
    final markers = <Marker>[];

    for (final task in tasks) {
      final place = task.place;
      if (place == null) continue;
      if (seen.contains(place.id)) continue;
      seen.add(place.id);

      final isActive = task.id == activeTaskId;

      markers.add(
        Marker(
          point: LatLng(place.lat, place.lng),
          width: 40,
          height: 48,
          child: GestureDetector(
            onTap: () =>
                ref.read(selectedTaskProvider.notifier).state = task,
            child: TaskMapPin(isActiveSession: isActive),
          ),
        ),
      );
    }

    return markers;
  }
}
