import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../presentation/pages/auth/splash_page.dart';
import '../../presentation/pages/auth/login_page.dart';
import '../../presentation/pages/auth/otp_page.dart';
import '../../presentation/pages/auth/pending_page.dart';
import '../../presentation/pages/auth/rejected_page.dart';
import '../../presentation/pages/auth/banned_page.dart';
import '../../presentation/pages/application/apply_page.dart';
import '../../presentation/pages/application/apply_details_page.dart';
import '../../presentation/pages/home/home_page.dart';
import '../../presentation/pages/home/announcement_detail_page.dart';
import '../../presentation/pages/tasks/tasks_tab_page.dart';
import '../../presentation/pages/tasks/task_detail_page.dart';
import '../../presentation/pages/tasks/task_rules_page.dart';
import '../../presentation/pages/tasks/active_session_page.dart';
import '../../presentation/pages/tasks/feedback_page.dart';
import '../../presentation/pages/map/map_page.dart';
import '../../presentation/pages/chat/chat_page.dart';
import '../../presentation/pages/profile/profile_page.dart';
import '../../presentation/pages/profile/performance_page.dart';
import '../../presentation/pages/profile/history_page.dart';
import '../../presentation/pages/profile/session_detail_page.dart';
import '../../presentation/pages/profile/rules_page.dart';
import '../../presentation/pages/profile/leaderboard_page.dart';
import '../../presentation/pages/profile/change_phone_page.dart';
import '../../presentation/pages/profile/about_page.dart';
import '../../presentation/pages/profile/settings_page.dart';
import '../../presentation/common/app_bottom_nav_bar.dart';

// Route constants
const String kSplash = '/';
const String kLogin = '/login';
const String kOtp = '/otp';
const String kApply = '/apply';
const String kApplyDetails = '/apply/details';
const String kPending = '/pending';
const String kRejected = '/rejected';
const String kBanned = '/banned';
const String kHome = '/home';
const String kAnnouncement = '/home/announcement/:id';
const String kTasks = '/tasks';
const String kTaskDetail = '/tasks/:id';
const String kTaskRules = '/tasks/:id/rules';
const String kActive = '/tasks/active';
const String kFeedback = '/feedback';
const String kMap = '/map';
const String kChat = '/chat';
const String kProfile = '/profile';
const String kPerformance = '/profile/performance';
const String kHistory = '/profile/history';
const String kSessionDetail = '/profile/history/:sessionId';
const String kRules = '/profile/rules';
const String kLeaderboard = '/profile/leaderboard';
const String kSettings = '/profile/settings';
const String kChangePhone = '/profile/change-phone';
const String kAbout = '/profile/about';

final rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: kSplash,
    routes: [
      // Pre-auth routes
      GoRoute(path: kSplash, builder: (_, __) => const SplashPage()),
      GoRoute(path: kLogin, builder: (_, __) => const LoginPage()),
      GoRoute(
        path: kOtp,
        builder: (_, state) {
          final extra = state.extra as Map<String, dynamic>?;
          final phone = extra?['phone'] as String? ?? '';
          return OtpPage(phone: phone);
        },
      ),
      GoRoute(path: kApply, builder: (_, __) => const ApplyPage()),
      GoRoute(
        path: kApplyDetails,
        builder: (_, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          return ApplyDetailsPage(
            fullName: extra['fullName'] as String? ?? '',
            nationalId: extra['nationalId'] as String? ?? '',
          );
        },
      ),
      GoRoute(path: kPending, builder: (_, __) => const PendingPage()),
      GoRoute(path: kRejected, builder: (_, __) => const RejectedPage()),
      GoRoute(path: kBanned, builder: (_, __) => const BannedPage()),

      // Feedback (full screen, no nav bar)
      GoRoute(
        path: kFeedback,
        builder: (_, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          return FeedbackPage(
            sessionId: extra['sessionId'] as String? ?? '',
          );
        },
      ),

      // Main app with bottom nav bar
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (_, state, child) => AppBottomNavBar(child: child),
        routes: [
          GoRoute(
            path: kHome,
            builder: (_, __) => const HomePage(),
            routes: [
              GoRoute(
                path: 'announcement/:id',
                builder: (_, state) => AnnouncementDetailPage(
                  id: state.pathParameters['id']!,
                ),
              ),
            ],
          ),
          GoRoute(
            path: kTasks,
            builder: (_, __) => const TasksTabPage(),
            routes: [
              GoRoute(
                path: 'active',
                builder: (_, __) => const ActiveSessionPage(),
              ),
              GoRoute(
                path: ':id',
                builder: (_, state) => TaskDetailPage(
                  id: state.pathParameters['id']!,
                ),
                routes: [
                  GoRoute(
                    path: 'rules',
                    builder: (_, state) => TaskRulesPage(
                      campaignId: state.pathParameters['id']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          GoRoute(path: kMap, builder: (_, __) => const MapPage()),
          GoRoute(path: kChat, builder: (_, __) => const ChatPage()),
          GoRoute(
            path: kProfile,
            builder: (_, __) => const ProfilePage(),
            routes: [
              GoRoute(
                path: 'settings',
                builder: (_, __) => const SettingsPage(),
              ),
              GoRoute(
                path: 'performance',
                builder: (_, __) => const PerformancePage(),
              ),
              GoRoute(
                path: 'history',
                builder: (_, __) => const HistoryPage(),
                routes: [
                  GoRoute(
                    path: ':sessionId',
                    builder: (_, state) => SessionDetailPage(
                      sessionId: state.pathParameters['sessionId']!,
                    ),
                  ),
                ],
              ),
              GoRoute(
                path: 'rules',
                builder: (_, state) => RulesPage(
                  requireConfirm:
                      state.uri.queryParameters['requireConfirm'] == 'true',
                ),
              ),
              GoRoute(
                path: 'leaderboard',
                builder: (_, __) => const LeaderboardPage(),
              ),
              GoRoute(
                path: 'change-phone',
                builder: (_, __) => const ChangePhonePage(),
              ),
              GoRoute(
                path: 'about',
                builder: (_, __) => const AboutPage(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
