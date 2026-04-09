# EFADAA

A volunteer management mobile application for the drug abuse awareness movement in Egypt. Built with Flutter, the app enables volunteers to discover tasks, track sessions via GPS, receive real-time announcements, and interact with an AI chatbot -- all in Arabic (RTL).

## Tech Stack

| Layer              | Technology                              |
| ------------------ | --------------------------------------- |
| Framework          | Flutter 3.11+                           |
| State Management   | Riverpod (hooks_riverpod + generators)  |
| Routing            | go_router                               |
| Networking         | Dio (REST) + Socket.IO (real-time)      |
| Models             | Freezed + json_serializable             |
| Maps               | flutter_map + Geolocator                |
| Storage            | flutter_secure_storage / SharedPrefs    |
| UI                 | Material 3, Cairo font, Lottie, Shimmer |

## Project Structure

```
lib/
├── main.dart                  # Entry point
├── app.dart                   # MaterialApp config (theme, locale, router)
├── core/
│   ├── auth/                  # Auth state & token utilities
│   ├── constants/             # Strings, colors, text styles, API endpoints
│   ├── enums/                 # ApplicationStatus, SessionStatus, TaskStatus, etc.
│   ├── errors/                # AppException, Failure classes
│   ├── extensions/            # Context helpers
│   ├── network/               # Dio client, interceptors (auth, refresh, error, log)
│   ├── router/                # go_router configuration
│   ├── services/              # Auth, Location, Socket.IO, Notification, Background
│   └── utils/                 # Date formatting, ID generation, validators
├── data/
│   ├── models/                # Freezed data models
│   └── repositories/          # API abstraction layer
├── presentation/
│   ├── pages/                 # Screens organized by feature
│   ├── common/                # Reusable UI components
│   ├── forms/                 # Form fields & input widgets
│   ├── map/                   # Map UI components
│   └── sheets/                # Bottom sheets
└── providers/                 # Riverpod providers
```

## Features

### Authentication
- Phone number + OTP login flow
- Token-based auth with automatic refresh (Dio interceptor queue)
- Application status routing: pending / approved / rejected / banned

### Home (Announcements)
- Global and area-specific announcements
- Auto-refresh every 60 seconds + pull-to-refresh
- Announcement detail with full content and attachments

### Tasks
- Browse available tasks with filters (today / open)
- Enroll after confirming rules
- Active session page with live timer, photo uploads, and feedback

### Map
- Interactive map with task pins and center markers
- Live volunteer location tracking during sessions
- Proximity threshold visualization (default 300m)

### Chat
- AI-powered chatbot with session management (5-min idle timeout)
- Optimistic message rendering with retry on failure

### Profile
- Performance metrics (consistency score, achievement score, GPS accuracy)
- Session history with detail view
- Leaderboard
- Rules & terms, settings, about page

## Architecture

```
Presentation (Pages/Widgets)
        │
        ▼
   Providers (Riverpod)
        │
        ▼
  Repositories (API abstraction)
        │
        ▼
   Dio Client ──► REST API (http://host:3000/api)
   Socket.IO  ──► /location, /notifications
```

**Provider types used:**
- `FutureProvider.autoDispose` -- async data (profile, tasks, feed, sessions)
- `StateNotifierProvider` -- complex state (chat, enrollment, location socket)
- `StateProvider` -- simple UI state (selected task on map)

**Interceptor chain:** Auth -> Refresh (401 queue) -> Error -> Log

## API Endpoints

| Area        | Method | Endpoint                                   |
| ----------- | ------ | ------------------------------------------ |
| Auth        | POST   | `/api/auth/login`                          |
|             | POST   | `/api/auth/send-otp`                       |
|             | POST   | `/api/auth/verify-otp`                     |
|             | POST   | `/api/auth/refresh-token`                  |
|             | POST   | `/api/auth/logout`                         |
| Volunteers  | POST   | `/api/volunteers/apply`                    |
|             | GET    | `/api/volunteers/me`                       |
|             | PATCH  | `/api/volunteers/me/fcm-token`             |
| Tasks       | GET    | `/api/campaigns/mine`                      |
|             | GET    | `/api/campaigns/:id`                       |
|             | POST   | `/api/campaigns/:id/enroll`                |
| Sessions    | GET    | `/api/sessions/active`                     |
|             | GET    | `/api/sessions/history`                    |
|             | POST   | `/api/sessions/:id/gps-ping`              |
|             | POST   | `/api/sessions/:id/leave`                  |
|             | POST   | `/api/sessions/:id/photos`                |
|             | POST   | `/api/sessions/:id/feedback`              |
| Feed        | GET    | `/api/feed`                                |
| Rules       | GET    | `/api/rules`                               |
|             | POST   | `/api/rules/confirm`                       |
| Performance | GET    | `/api/performance/me`                      |
|             | GET    | `/api/performance/leaderboard`             |
| Map         | GET    | `/api/centers`                             |
| Chat        | POST   | `/api/chat/sessions/:sessionId/messages`   |
| Uploads     | POST   | `/api/uploads/presign`                     |

**Response envelope:** `{ "data": ..., "message": "...", "statusCode": 200 }`

## WebSocket Events

| Namespace        | Event                  | Direction | Purpose                    |
| ---------------- | ---------------------- | --------- | -------------------------- |
| `/location`      | `volunteer:location`   | emit      | GPS ping during session    |
|                  | `session:confirmed`    | listen    | Session arrival confirmed  |
| `/notifications` | `feed:new-announcement`| listen    | New announcement pushed    |
|                  | `feed:new-content`     | listen    | Content update pushed      |

## Data Models

All models use **Freezed** for immutability, auto-generated equality, `copyWith`, and JSON serialization.

| Model              | Key Fields                                                        |
| ------------------ | ----------------------------------------------------------------- |
| `UserModel`        | id, phone, createdAt                                              |
| `VolunteerModel`   | name, nationalId, photo, governorate, area, education, hasCar, status |
| `TaskModel`        | title, description, place, date/time, maxVolunteers, enrolledCount |
| `SessionModel`     | volunteerId, taskId, status, enrollment/start/end times, photos   |
| `PlaceModel`       | name, type, lat/lng, address, proximityThreshold                  |
| `CenterModel`      | name, lat/lng, address, phone                                     |
| `AnnouncementModel`| title, body, targetGroup, attachments, priority                   |
| `ChatMessageModel` | content, role (user/assistant), status, timestamp                 |
| `PerformanceModel` | consistencyScore, achievementScore, gpsPings, completedSessions   |
| `RulesModel`       | content, version, updatedAt                                       |

## Routes

```
/                          Splash
/login                     Phone login
/otp                       OTP verification
/apply                     Volunteer application
/apply/details             Application details form
/pending                   Application under review
/rejected                  Application rejected
/banned                    Account suspended

[Bottom Nav Shell]
├── /home                  Announcements feed
│   └── /home/announcement/:id
├── /tasks                 Task list
│   ├── /tasks/active      Active session
│   └── /tasks/:id         Task detail
│       └── /tasks/:id/rules
├── /map                   Map view
├── /chat                  AI chatbot
└── /profile               Profile
    ├── /profile/settings
    ├── /profile/performance
    ├── /profile/history
    │   └── /profile/history/:sessionId
    ├── /profile/leaderboard
    ├── /profile/rules
    ├── /profile/change-phone
    └── /profile/about

/feedback                  Post-session feedback (full-screen)
```

## Getting Started

### Prerequisites
- Flutter SDK 3.11+
- Dart SDK 3.0+

### Setup

```bash
# Install dependencies
flutter pub get

# Generate Freezed models & Riverpod providers
dart run build_runner build --delete-conflicting-outputs

# Run the app
flutter run
```

### Configuration

Update the API base URL in [api_constants.dart](lib/core/constants/api_constants.dart):

```dart
static const String baseUrl = 'http://<your-server-ip>:3000';
```

### Currently Disabled

The following features are prepared but not yet active:
- **Firebase** -- push notifications (FCM)
- **Camera** -- direct photo capture
- **Background Service** -- background sync/GPS
- **Local Notifications**

## Design

- **Theme:** Material 3 with brand color `#C8A882`
- **Font:** Cairo (Arabic typography)
- **Locale:** Arabic only, RTL layout
- **Orientation:** Portrait locked
