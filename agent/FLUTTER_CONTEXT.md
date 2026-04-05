# Edman Flutter App — Agent Context

> This file is the single source of truth for the Flutter mobile application.
> Read every section before writing any code. Do not invent anything not listed here.

---

## What This App Is

Volunteer coordination mobile app for the Egyptian Anti-Drug Fund (صندوق مكافحة وعلاج الإدمان والتعاطي).
Arabic RTL only. Volunteers discover drug-awareness campaigns at specific locations, GPS check-in, complete tasks with proof photos, get ranked within their region, and receive real-time announcements.

**Users:** Volunteers only (admins have a separate web panel — not this app).
**Language:** Arabic (RTL). All UI strings are Arabic. Code and config are English.

---

## Tech Stack

| Concern | Choice |
|---|---|
| Framework | Flutter 3.x (Dart) |
| Target | iOS 14+ and Android 8+ (API 26+) |
| Orientation | Portrait only — lock in AndroidManifest + Info.plist |
| Direction | RTL everywhere — wrap MaterialApp with `Directionality(textDirection: TextDirection.rtl)` |
| State Management | Riverpod (`flutter_riverpod` + `riverpod_annotation` + `hooks_riverpod`) |
| Navigation | GoRouter — declarative, with redirect guard for auth + applicationStatus |
| HTTP | Dio — with auth interceptor, refresh interceptor, error interceptor |
| WebSocket | `socket_io_client` — two separate Socket instances |
| Secure Storage | `flutter_secure_storage` — JWT tokens, rules confirmed version |
| Preferences | `shared_preferences` — non-sensitive UI state |
| Push | `firebase_messaging` — FCM foreground + background + terminated |
| Maps | `google_maps_flutter` |
| Camera | `camera` package |
| Location | `geolocator` + `permission_handler` |
| Background | `flutter_background_service` + `flutter_local_notifications` |

---

## pubspec.yaml — Complete Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter

  # State & Navigation
  flutter_riverpod: ^2.5.1
  riverpod_annotation: ^2.3.5
  hooks_riverpod: ^2.5.1
  flutter_hooks: ^0.20.5
  go_router: ^13.2.0

  # Networking
  dio: ^5.4.3
  socket_io_client: ^2.0.3+1

  # Storage
  flutter_secure_storage: ^9.0.0
  shared_preferences: ^2.2.3

  # Firebase
  firebase_core: ^2.30.1
  firebase_messaging: ^14.9.1

  # Maps & Location
  google_maps_flutter: ^2.6.0
  geolocator: ^11.0.0
  permission_handler: ^11.3.1

  # Camera & Media
  camera: ^0.10.5+9
  image_picker: ^1.1.2

  # Background
  flutter_background_service: ^5.0.5
  flutter_local_notifications: ^17.1.2

  # UI
  cached_network_image: ^3.3.1
  shimmer: ^3.0.0
  lottie: ^3.1.0
  url_launcher: ^6.2.6
  share_plus: ^9.0.0
  pinput: ^5.0.0
  dropdown_button2: ^2.3.9
  timeago: ^3.6.1

  # Utilities
  freezed_annotation: ^2.4.1
  json_annotation: ^4.9.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  build_runner: ^2.4.9
  riverpod_generator: ^2.3.11
  freezed: ^2.4.7
  json_serializable: ^6.8.0
  flutter_lints: ^4.0.0
```

---

## Project Folder Structure

```
lib/
├── main.dart
├── app.dart                          ← MaterialApp + GoRouter + ProviderScope
├── core/
│   ├── constants/
│   │   ├── api_constants.dart        ← base URL, endpoint strings
│   │   ├── app_colors.dart
│   │   ├── app_text_styles.dart
│   │   └── app_strings.dart          ← all Arabic UI strings as constants
│   ├── enums/
│   │   └── app_enums.dart            ← ApplicationStatus, SessionStatus, VolunteerGroup, etc.
│   ├── errors/
│   │   ├── app_exception.dart
│   │   └── failure.dart
│   ├── extensions/
│   │   └── context_extension.dart
│   ├── network/
│   │   ├── dio_client.dart           ← Dio setup with interceptors
│   │   ├── auth_interceptor.dart     ← injects Authorization header
│   │   ├── refresh_interceptor.dart  ← handles 401 → refresh token
│   │   └── api_response.dart         ← unified response wrapper
│   ├── router/
│   │   ├── app_router.dart           ← GoRouter definition
│   │   └── route_guard.dart          ← redirect logic based on auth + applicationStatus
│   ├── services/
│   │   ├── auth_service.dart         ← token read/write/clear via flutter_secure_storage
│   │   ├── socket_service.dart       ← manages /location and /notifications sockets
│   │   ├── location_service.dart     ← geolocator wrapper, distance calculation
│   │   ├── notification_service.dart ← FCM init + local notifications
│   │   └── background_service.dart   ← flutter_background_service setup
│   └── utils/
│       ├── date_utils.dart
│       └── validators.dart
├── data/
│   ├── models/                       ← freezed + json_serializable models
│   │   ├── user_model.dart
│   │   ├── volunteer_model.dart
│   │   ├── task_model.dart
│   │   ├── session_model.dart
│   │   ├── announcement_model.dart
│   │   ├── place_model.dart
│   │   ├── center_model.dart
│   │   ├── subtask_model.dart
│   │   ├── performance_model.dart
│   │   ├── rules_model.dart
│   │   └── chat_message_model.dart
│   └── repositories/
│       ├── auth_repository.dart
│       ├── volunteer_repository.dart
│       ├── task_repository.dart
│       ├── session_repository.dart
│       ├── feed_repository.dart
│       ├── rules_repository.dart
│       ├── performance_repository.dart
│       ├── map_repository.dart
│       └── chat_repository.dart
├── presentation/
│   ├── common/                       ← reusable widgets
│   │   ├── app_bottom_nav_bar.dart
│   │   ├── app_top_bar.dart
│   │   ├── status_badge.dart
│   │   ├── task_card.dart
│   │   ├── announcement_card.dart
│   │   ├── announcement_banner.dart
│   │   ├── stat_card.dart
│   │   ├── leaderboard_row.dart
│   │   ├── session_history_item.dart
│   │   ├── subtask_row.dart
│   │   ├── photo_grid.dart
│   │   ├── score_gauge.dart
│   │   ├── session_timer_display.dart
│   │   ├── photo_timer_badge.dart
│   │   ├── profile_header.dart
│   │   ├── loading_skeleton.dart
│   │   ├── empty_state.dart
│   │   ├── error_retry_view.dart
│   │   └── confirmation_dialog.dart
│   ├── forms/                        ← form-specific widgets
│   │   ├── phone_input_field.dart
│   │   ├── otp_input_row.dart
│   │   ├── arabic_text_field.dart
│   │   ├── arabic_text_area.dart
│   │   ├── app_dropdown.dart
│   │   ├── toggle_switch.dart
│   │   └── confirmation_checkbox.dart
│   ├── map/                          ← map-specific widgets
│   │   ├── task_map_pin.dart
│   │   ├── center_map_pin.dart
│   │   ├── proximity_circle.dart
│   │   ├── map_place_bottom_sheet.dart
│   │   ├── map_filter_toggle.dart
│   │   └── live_location_dot.dart
│   ├── sheets/                       ← bottom sheets + overlays
│   │   ├── leave_reason_sheet.dart
│   │   ├── subtask_completion_sheet.dart
│   │   └── photo_prompt_overlay.dart
│   └── pages/
│       ├── auth/
│       │   ├── splash_page.dart
│       │   ├── login_page.dart
│       │   ├── otp_page.dart
│       │   ├── pending_page.dart
│       │   ├── rejected_page.dart
│       │   └── banned_page.dart
│       ├── application/
│       │   └── apply_page.dart
│       ├── home/
│       │   ├── home_page.dart
│       │   └── announcement_detail_page.dart
│       ├── tasks/
│       │   ├── tasks_tab_page.dart        ← shell that shows State A/B/C
│       │   ├── task_list_page.dart        ← State A
│       │   ├── task_detail_page.dart      ← read-only detail + enroll
│       │   ├── waiting_arrival_page.dart  ← State B
│       │   ├── active_session_page.dart   ← State C
│       │   └── feedback_page.dart         ← post-session feedback (mandatory)
│       ├── map/
│       │   └── map_page.dart
│       ├── chat/
│       │   └── chat_page.dart
│       └── profile/
│           ├── profile_page.dart
│           ├── performance_page.dart
│           ├── history_page.dart
│           ├── session_detail_page.dart
│           ├── rules_page.dart
│           └── leaderboard_page.dart
└── providers/
    ├── auth_provider.dart
    ├── session_provider.dart
    ├── task_provider.dart
    ├── feed_provider.dart
    ├── map_provider.dart
    ├── chat_provider.dart
    ├── performance_provider.dart
    └── background_provider.dart
```

---

## GoRouter — All Routes

```dart
// Route constants
const String kSplash       = '/';
const String kLogin        = '/login';
const String kOtp          = '/otp';
const String kApply        = '/apply';
const String kPending      = '/pending';
const String kRejected     = '/rejected';
const String kBanned       = '/banned';
const String kHome         = '/home';
const String kAnnouncement = '/home/announcement/:id';
const String kTasks        = '/tasks';
const String kTaskDetail   = '/tasks/:id';
const String kActive       = '/tasks/active';
const String kFeedback     = '/tasks/feedback';
const String kMap          = '/map';
const String kChat         = '/chat';
const String kProfile      = '/profile';
const String kPerformance  = '/profile/performance';
const String kHistory      = '/profile/history';
const String kSessionDetail = '/profile/history/:sessionId';
const String kRules        = '/profile/rules';
const String kLeaderboard  = '/profile/leaderboard';
```

### Redirect Guard Logic

```
redirect called on every navigation:

1. No token in secure storage             → /login
2. Token exists, applicationStatus = null → /apply
3. applicationStatus = 'pending'          → /pending
4. applicationStatus = 'rejected'         → /rejected
5. applicationStatus = 'banned'           → /banned
6. applicationStatus = 'approved'         → allow (show tab bar)

After OTP verify: applicationStatus comes from API response.
Store it in flutter_secure_storage alongside tokens.
```

---

## All Pages — What Each One Does

### Pre-Auth (7 pages)

**SplashPage (`/`)**
- Show logo + brand name for 2s
- Check `flutter_secure_storage` for access token
- Verify token validity → call `GET /volunteers/me` silently
- Redirect based on applicationStatus (see guard logic above)
- No user interaction

**LoginPage (`/login`)**
- PhoneInputField with +20 prefix (Egyptian numbers only)
- Validates format before submitting
- `POST /auth/login { phone }` → receives `otpSessionToken`
- Store `otpSessionToken` in memory (not secure storage — it's short-lived)
- Navigate to /otp on success
- Show error snackbar on failure

**OtpPage (`/otp`)**
- 6-box OtpInputRow (Pinput)
- Auto-submit when 6th digit entered
- `POST /auth/verify-otp` with `otp-session-token` header + body `{ code }`
- On success: store `accessToken` + `refreshToken` + `applicationStatus` in flutter_secure_storage
- Redirect based on applicationStatus
- Countdown resend timer (60s). On expire: enable "إعادة إرسال الرمز" button → `POST /auth/resend-otp`
- Shake animation on wrong code

**ApplyPage (`/apply`)**
- Full application form. Shown when applicationStatus = null
- Fields: fullName (ArabicTextField), nationalId (ArabicTextField, 14 digits), governorate (AppDropdown), area (AppDropdown), educationalLevel (AppDropdown), hasCar (ToggleSwitch)
- National ID photo: tap → image_picker (camera or gallery) → `POST /uploads/presign` → PUT to presigned S3 URL → store returned `photoKey`
- Rules checkbox: ConfirmationCheckbox → tapping link navigates to /profile/rules (read-only mode, no confirm button)
- Submit: `POST /volunteers/apply { fullName, nationalId, nationalIdPhotoKey, governorate, area, educationalLevel, hasCar }`
- On success → /pending

**PendingPage (`/pending`)**
- Lottie animation (hourglass or waiting)
- "طلبك قيد المراجعة" message
- No actions. Listens for FCM notification with type `application_approved` or `application_rejected`
- On FCM: update applicationStatus in storage → redirect

**RejectedPage (`/rejected`)**
- Shows `rejectionReason` from stored volunteer data
- "إعادة التقديم" button → clears stored volunteer data → /apply

**BannedPage (`/banned`)**
- Shows ban reason
- "تواصل معنا" button → `url_launcher` opens `tel:19019`
- No other actions available

---

### Home Tab — الرئيسية (2 pages)

**HomePage (`/home`)**
- Section A — Global Announcements (targetGroup = null):
  - Horizontal PageView carousel
  - Each slide: AnnouncementBanner (full-width image + title overlay)
  - Dot indicators below
- Section B — Regional Announcements (targetGroup = volunteer's group):
  - Vertical ListView of AnnouncementCard widgets
  - Each card: title, 2-line body preview, author, timeago timestamp
- Data: `GET /feed` — single call. Client filters: `targetGroup == null` → carousel, `targetGroup == volunteerGroup` → list
- Real-time: subscribe to `/notifications` WebSocket on page init
  - `feed:new-announcement` event → prepend to relevant section
- Pull-to-refresh: re-call `GET /feed`
- Tap any announcement → /home/announcement/:id

**AnnouncementDetailPage (`/home/announcement/:id`)**
- Full title, full body text (Arabic, RTL)
- Author name + avatar placeholder + formatted date
- Attachments: if any S3 image keys, show as a scrollable image row
- Back arrow → /home

---

### Tasks Tab — المهام (5 pages + 2 sheets)

**TasksTabPage (`/tasks`)**
- Shell widget. On init: `GET /sessions/active`
  - Response = ACTIVE session → show ActiveSessionPage
  - Response = WAITING_ARRIVAL session → show WaitingArrivalPage
  - Response = null → show TaskListPage
- Badge on tab: show "1" if any active session exists

**TaskListPage (State A)**
- Header: "مهام اليوم"
- `GET /tasks/mine` → filter client-side by today's `scheduledDate`
- Render TaskCard for each task
- TaskCard shows: status badge (مفتوح green / مغلق red), place thumbnail (cached_network_image), place name + type, subtask bullets (max 3, then "..."), time range, distance (computed client-side using geolocator + Haversine), "تطوع" button
- "تطوع" tap:
  1. Check `rulesConfirmedVersion` in flutter_secure_storage
  2. If not confirmed or outdated: navigate to /profile/rules (with `requireConfirm: true` param) before proceeding
  3. After confirmation: `POST /tasks/:id/enroll` → session created (WAITING_ARRIVAL) → TasksTabPage re-evaluates → WaitingArrivalPage
- Tap card body (not button) → /tasks/:id (read-only detail)
- Empty state: EmptyState widget with "لا توجد مهام اليوم"
- Loading: LoadingSkeleton (3 TaskCard skeletons)

**TaskDetailPage (`/tasks/:id`) — Read-only**
- `GET /tasks/:id`
- Large place image (cached_network_image), place name, place description text
- "تفاصيل عن المكان" expandable section
- Subtasks list (bullet points, not checkboxes — read-only here)
- Time range + distance + map pin icon (tap → `url_launcher` opens Google Maps with place lat/lng)
- "تطوع" CTA button (same rules gate + enroll logic as TaskListPage)
- "شارك" button → share_plus with task name + place name
- Status badge at top

**WaitingArrivalPage (State B)**
- Yellow "في انتظار وصولك" status badge
- Place image + task title
- Enrollment details: "تسجلت: [enrolledAt formatted]", "تنتهي: [endTime formatted]"
- "عرض على الخريطة" button → switches to Map tab, highlights this task's place pin
- "مغادرة" button → show LeaveReasonSheet
- Background activity (started by TasksTabPage on entry to this state):
  - Connect WebSocket `/location` socket
  - Start sending `volunteer:location { lat, lng }` every 15 minutes via `geolocator.getPositionStream()`
  - Listen for `session:confirmed` event from server → when received, store `startedAt` from payload → transition to ActiveSessionPage
- GPS permission must be granted before this state renders; if not, show permission prompt

**ActiveSessionPage (State C)**
- SessionTimerDisplay: counts up from `session.startedAt` (UTC). Use a `Timer.periodic` every second. Pull `startedAt` from the `session:confirmed` WebSocket event payload.
- Task title + small place image
- Subtasks checklist: SubtaskRow for each subtask. Tap → SubtaskCompletionSheet
- "تنتهي: [endTime]" shown to let volunteer know when auto-complete fires
- PhotoTimerBadge: shows "الصورة القادمة خلال X دقيقة" — counts down from 30 min, resets after each photo
- "عرض على الخريطة" button
- "مغادرة" button → LeaveReasonSheet
- GPS pings continue every 15 min (already running from State B)
- Photo timer: 30-min `Timer` — when fires:
  - If foreground: show PhotoPromptOverlay (full-screen, cannot dismiss without taking photo)
  - If background: fire local notification via flutter_local_notifications → tap notification → PhotoPromptOverlay
- Auto-complete: when current time >= task.endTime → server job fires Session(COMPLETED) → server stops accepting GPS pings → app detects via next API poll or WebSocket event → navigate to FeedbackPage

**FeedbackPage (`/tasks/feedback`) — MANDATORY**
- Triggered after session ends (both COMPLETED and LEFT_EARLY)
- "شكراً على تطوعك" heading
- ArabicTextArea: "أكتب ملاحظاتك عن الحملة..." (required, cannot submit empty)
- "إرسال الملاحظات" button → `POST /sessions/:id/feedback { text }` → navigate to /tasks (State A)
- No back button / no skip. User cannot leave this screen without submitting.
- If user force-closes app: store feedback draft in shared_preferences, re-show on next app launch if pending session has no feedback

---

### Map Tab — الخريطة (1 page)

**MapPage (`/map`)**
- Full-screen Google Map
- On init: request location permission → get current position → center map
- Data: `GET /tasks/mine` + `GET /centers` → called in parallel
- Task places → red TaskMapPin markers (custom marker with place thumbnail + task count badge)
- Centers → green CenterMapPin markers
- ProximityCircle overlay around each task pin (radius = place.proximityThresholdMeters, default 300m)
- LiveLocationDot: blue pulsing dot at volunteer's current position (updated every 15 min via geolocator stream, same as WebSocket ping)
- If active session exists: that task's place pin is highlighted green
- Tap any red pin → MapPlaceBottomSheet:
  - Place name + type
  - List of open tasks at this place
  - "الذهاب" button → url_launcher opens Google Maps navigation
  - Tap a task → /tasks/:id
- MapFilterToggle (floating): "المهام المتاحة" (show only open tasks) / "كل الأماكن" (all places)
- GPS unavailable: center on group default area, show snackbar "يرجى تفعيل الموقع"

---

### Chat Tab — المحادثة (1 page)

**ChatPage (`/chat`)**
- `GET /chatbot/history` on init (load last 50 messages, paginate up on scroll)
- Messages rendered as bubbles: user messages (right-aligned, brand color background), assistant messages (left-aligned, white card)
- Arabic text, RTL direction per bubble
- ArabicTextField at bottom + send icon button
- Send: `POST /chatbot/message { message }` → append reply to list
- Show typing indicator (3 animated dots) while awaiting response
- Pull-up pagination for older messages
- If chatbot reply contains "19019": render as tappable `tel:19019` link

---

### Profile Tab — حسابي (6 pages)

**ProfilePage (`/profile`)**
- ProfileHeader: curved beige top section, avatar (uploadable via image_picker → S3), name, phone, group badge, active status dot
- Stats row: 3 StatCards (ساعة تطوع / مهمة مكتملة / أماكن زيارة) — data from `GET /volunteers/me`
- Current volunteering section: shows active task name if session exists
- Info section (collapsible): phone number, area, age, education level, national ID (masked: 03****305)
- Action buttons: "أدائي" → /profile/performance, "سجلي" → /profile/history, "القوانين" → /profile/rules, "الترتيب" → /profile/leaderboard
- "تسجيل الخروج" → `POST /auth/logout` → clear secure storage → /login

**PerformancePage (`/profile/performance`)**
- `GET /performance/me`
- Two ScoreGauge widgets: consistencyScore (0–100%) + achievementScore (0–100%)
- Stats breakdown below gauges:
  - Total GPS pings
  - Pings within range (count + %)
  - Session time GPS-confirmed %
  - Total completed sessions

**HistoryPage (`/profile/history`)**
- `GET /volunteers/me/history`
- Two sections (not tabs — stacked vertically):
  - "المهام المكتملة": list of SessionHistoryItem widgets (task title, place, date, hours, status chip)
  - "الأماكن التي زرتها": distinct places list (place name, visit count, last visited date)
- Tap SessionHistoryItem → /profile/history/:sessionId

**SessionDetailPage (`/profile/history/:sessionId`)**
- Task title, place name, session start + end times, total duration formatted as "ساعتان و 35 دقيقة"
- Completed subtasks list (with notes if any were added)
- GPS stats: total pings, within range count, consistency %
- PhotoGrid: thumbnails of all periodic proof photos taken in this session (tappable for full-screen view)
- No actions — read-only

**RulesPage (`/profile/rules`)**
- `GET /rules` on init
- Scrollable Arabic text (full rules document)
- Shows: "آخر تحديث: [updatedAt]" + "الإصدار [version]"
- If `requireConfirm: true` (passed from enrollment gate):
  - Confirm button is DISABLED until user scrolls to bottom (detect via ScrollController)
  - On scroll to bottom: button enables
  - Button text: "أقر بقراءة القوانين والموافقة عليها"
  - Tap: `POST /rules/confirm` → store `rulesConfirmedVersion` in flutter_secure_storage → pop with result `true`
- If `requireConfirm: false` (accessed from profile menu): show as read-only, no confirm button

**LeaderboardPage (`/profile/leaderboard`)**
- `GET /performance/leaderboard` (scoped to volunteer's group by server)
- Header: "ترتيب منطقة [groupName]"
- Filter row: toggle between "بالساعات" / "بالمهام" / "بالتقييم" — changes sort param in API call
- ListView of LeaderboardRow: rank number badge, name, hours/tasks/score value
- Current user's row highlighted with brand color background
- Podium treatment for top 3: gold/silver/bronze rank badges

---

## WebSocket Management

### Two Sockets — Never Mix Them

```
Socket 1: /location
  namespace: '/location'
  JWT in handshake: socket.handshake.auth.token = accessToken
  Start: when session status becomes WAITING_ARRIVAL or ACTIVE
  Stop: when session ends (COMPLETED, LEFT_EARLY) or on logout
  Send every 15 min: emit('volunteer:location', { lat, lng })
  Listen: 'session:confirmed' → { sessionId, startedAt, taskTitle, placeName }

Socket 2: /notifications
  namespace: '/notifications'
  JWT in handshake: same pattern
  Start: on login / app foreground
  Stop: on logout
  Listen: 'feed:new-announcement' → prepend to feed
  Listen: 'feed:new-content' → show local notification banner
```

### Socket Service Pattern

```dart
class SocketService {
  late Socket _locationSocket;
  late Socket _notificationSocket;

  void connectLocation(String token) { /* ... */ }
  void connectNotifications(String token) { /* ... */ }
  void sendLocationPing(double lat, double lng) { /* ... */ }
  void onSessionConfirmed(Function(Map) callback) { /* ... */ }
  void onNewAnnouncement(Function(Map) callback) { /* ... */ }
  void disconnectLocation() { /* ... */ }
  void disconnectAll() { /* ... */ }
}
```

---

## Background Service

Runs when app is minimized during an ACTIVE session.

```
flutter_background_service setup:
  - Starts on session ACTIVE
  - Stops on session end / app foreground

Background tasks:
  1. GPS ping: geolocator.getCurrentPosition() every 15 min
     → emit volunteer:location to /location socket
     → if socket dropped: queue ping, flush on reconnect (max 5 queued)

  2. Photo timer: 30-min countdown
     → when fires: flutter_local_notifications.show(...)
       title: "وقت التقاط صورة إثبات الحضور"
       body: "الصورة رقم X مطلوبة الآن"
     → tap notification → app foreground → PhotoPromptOverlay shown

Notification channels (Android):
  - channel id: 'photo_reminder' (high importance)
  - channel id: 'announcements' (default importance)
  - channel id: 'session' (low importance, persistent)
```

---

## Dio Client — Interceptors

```dart
// auth_interceptor.dart
// On every request: inject Authorization: Bearer <accessToken>

// refresh_interceptor.dart
// On 401 response:
//   1. POST /auth/refresh-token with refresh token
//   2. Store new accessToken
//   3. Retry original request
//   4. If refresh fails (401 on refresh): clear storage → navigate to /login

// error_interceptor.dart
// Transform DioException into AppException with Arabic error message
// Network error → AppException('لا يوجد اتصال بالإنترنت')
// 403 → AppException('ليس لديك صلاحية')
// 404 → AppException('غير موجود')
// 422 → extract first validation error message from response.data.message
// 500 → AppException('خطأ في الخادم، حاول مجدداً')
```

---

## API Endpoints Called by Flutter

All endpoints use base URL from `api_constants.dart`.
All requests include `Authorization: Bearer <accessToken>` header (via Dio interceptor).

```
Auth:
  POST   /api/auth/login                    body: { phone }
  POST   /api/auth/verify-otp              header: otp-session-token; body: { code }
  POST   /api/auth/logout
  POST   /api/auth/refresh-token           header: authorization-refresh Bearer <token>
  POST   /api/auth/resend-otp             header: otp-session-token

Volunteers:
  POST   /api/volunteers/apply             body: { fullName, nationalId, nationalIdPhotoKey, governorate, area, educationalLevel, hasCar }
  GET    /api/volunteers/me
  GET    /api/volunteers/me/history
  PATCH  /api/volunteers/me/fcm-token      body: { fcmToken }

Uploads:
  POST   /api/uploads/presign              body: { filename, contentType }
  [PUT presigned S3 URL — direct to S3, not through Dio client]

Tasks:
  GET    /api/tasks/mine
  GET    /api/tasks/:id
  POST   /api/tasks/:id/enroll

Sessions:
  GET    /api/sessions/active
  GET    /api/sessions/history
  POST   /api/sessions/:id/gps-ping        body: { lat, lng }  [REST fallback only]
  POST   /api/sessions/:id/subtasks/:sid   body: { notes?, photoKey? }
  POST   /api/sessions/:id/leave           body: { reason }
  POST   /api/sessions/:id/photos          body: { photoKey }
  POST   /api/sessions/:id/feedback        body: { text }

Feed:
  GET    /api/feed

Rules:
  GET    /api/rules
  POST   /api/rules/confirm

Performance:
  GET    /api/performance/me

Map:
  GET    /api/tasks/mine                   [reused — already have task data]
  GET    /api/centers

Chat:
  POST   /api/chatbot/message              body: { message }
  GET    /api/chatbot/history
```

---

## Enums Used in Flutter

```dart
enum ApplicationStatus { pending, approved, rejected, banned }

enum SessionStatus { waitingArrival, active, completed, leftEarly, abandoned }

enum VolunteerGroup { haram, faisal }  // extensible

enum TaskStatus { open, full, inProgress, completed, cancelled }

enum MessageRole { user, assistant }
```

---

## Design System

### Colors
```dart
// app_colors.dart
static const Color brand       = Color(0xFFC8A882);  // warm tan — primary CTA
static const Color bgApp       = Color(0xFFF5F0EB);  // app background
static const Color bgCard      = Color(0xFFFFFFFF);  // card background
static const Color textPrimary = Color(0xFF1A1A1A);
static const Color textSecond  = Color(0xFF666666);
static const Color textMuted   = Color(0xFF999999);
static const Color statusOpen  = Color(0xFF27AE60);  // مفتوح
static const Color statusClosed= Color(0xFFE74C3C);  // مغلق
static const Color statusWait  = Color(0xFFF39C12);  // انتظار
static const Color redCTA      = Color(0xFFE74C3C);  // destructive buttons
```

### Typography
```dart
// app_text_styles.dart — Cairo font for all Arabic text
// Display: Cairo Bold 24px+
// Body: Cairo Regular 14-16px
// Caption: Cairo Regular 12px
// Timer/Data: IBM Plex Mono Bold 32px (SessionTimerDisplay)
```

### Spacing & Radius
```dart
// Cards: BorderRadius.circular(16)
// Buttons (pill): BorderRadius.circular(25), height: 50
// Inputs: BorderRadius.circular(12)
// Card shadow: BoxShadow(color: Colors.black12, blurRadius: 12, offset: Offset(0, 2))
```

### Primary Button Pattern
```dart
// Full-width, 50px height, pill shape, brand color
SizedBox(
  width: double.infinity,
  height: 50,
  child: ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.brand,
      shape: StadiumBorder(),
    ),
    onPressed: ...,
    child: Text('تأكيد', style: TextStyle(color: Colors.white, fontFamily: 'Cairo', fontWeight: FontWeight.bold)),
  ),
)
```

### Destructive Button Pattern
```dart
// Same shape but redCTA color — used for انهاء المهمة, تأكيد المغادرة
backgroundColor: AppColors.redCTA,
```

---

## Key Behaviors — Do Not Get These Wrong

1. **Rules gate before first enrollment**: Before `POST /tasks/:id/enroll`, always check if `rulesConfirmedVersion` in secure storage matches the version from `GET /rules`. If not → navigate to RulesPage with `requireConfirm: true` first.

2. **Session:confirmed is the source of truth for timer start**: Never start the session timer from client-side enroll time. Always wait for `session:confirmed` WebSocket event and use `startedAt` from its payload.

3. **FeedbackPage cannot be skipped**: After any session end (COMPLETED or LEFT_EARLY), always push FeedbackPage. No back button. No way around it. `POST /sessions/:id/feedback` must succeed before navigating to State A.

4. **Photo prompt cannot be dismissed**: PhotoPromptOverlay has no dismiss button and no back gesture. Only way out is taking a photo + uploading it.

5. **TasksTabPage owns session state**: All three task states (A/B/C) are managed by one shell widget that calls `GET /sessions/active` on init and when returning from other pages. Do not spread session state logic across multiple pages.

6. **Distance is computed client-side**: `geolocator.distanceBetween(vLat, vLng, pLat, pLng)` → convert meters to minutes (walking: 80m/min). Never ask backend for distance.

7. **WebSocket /location only runs during session**: Start it on WAITING_ARRIVAL, stop it when session ends. Do not run it globally.

8. **FCM token must be sent to backend on login**: After `POST /auth/verify-otp` succeeds and applicationStatus = approved → immediately call `PATCH /api/volunteers/me/fcm-token { fcmToken }` with the token from `FirebaseMessaging.instance.getToken()`.

9. **TaskListPage filters by today client-side**: `GET /tasks/mine` returns all tasks for the group. Filter by `scheduledDate == today` on the client. Do not add a date query param.

10. **Map tab calls two endpoints in parallel**: `GET /tasks/mine` + `GET /centers` using `Future.wait([...])`.

---

## Offline Behavior

- Cache last successful `GET /feed` response in shared_preferences → show on next open if offline
- Cache last successful `GET /tasks/mine` → show stale data with "آخر تحديث: [time]" banner
- Session timer continues locally if network drops — server time is authoritative on next sync
- GPS ping queue: if WebSocket drops during active session, store up to 5 pings locally, flush on reconnect via REST fallback `POST /sessions/:id/gps-ping`
- Subtask completion: if request fails, show retry option. Do not mark as complete locally until server confirms.

---

## What NOT to Build

- No admin features — admin has a separate web panel
- No social login (Google/Facebook buttons shown in Figma are placeholders — not wired)
- No in-app browser — all external links open via url_launcher
- No offline-first sync engine — simple cache-on-success only
- No analytics SDK
- No crash reporting SDK (add later)
- No tablet layout — phone only, portrait only
