enum ApplicationStatus {
  pending,
  approved,
  rejected,
  banned;

  static ApplicationStatus? fromString(String? value) {
    if (value == null) return null;
    return ApplicationStatus.values.firstWhere(
      (e) => e.name == value,
      orElse: () => ApplicationStatus.pending,
    );
  }
}

enum SessionStatus {
  waitingArrival,
  active,
  completed,
  leftEarly,
  abandoned;

  static SessionStatus fromString(String value) {
    return SessionStatus.values.firstWhere(
      (e) => e.name == value,
      orElse: () => SessionStatus.waitingArrival,
    );
  }
}

enum VolunteerGroup {
  haram,
  faisal;

  static VolunteerGroup fromString(String value) {
    return VolunteerGroup.values.firstWhere(
      (e) => e.name == value,
      orElse: () => VolunteerGroup.haram,
    );
  }
}

enum TaskStatus {
  open,
  full,
  inProgress,
  completed,
  cancelled;

  static TaskStatus fromString(String value) {
    return TaskStatus.values.firstWhere(
      (e) => e.name == value,
      orElse: () => TaskStatus.open,
    );
  }
}

enum MessageRole {
  user,
  assistant;

  static MessageRole fromString(String value) {
    return MessageRole.values.firstWhere(
      (e) => e.name == value,
      orElse: () => MessageRole.user,
    );
  }
}

enum MessageStatus {
  sending,
  sent,
  error;

  static MessageStatus fromString(String value) {
    return MessageStatus.values.firstWhere(
      (e) => e.name == value,
      orElse: () => MessageStatus.sent,
    );
  }
}

enum LeaderboardSortBy {
  hours,
  tasks,
  score;
}

enum Governorate {
  cairo('القاهرة'),
  giza('الجيزة'),
  alexandria('الإسكندرية');

  final String label;
  const Governorate(this.label);
}

enum Area {
  haram('الهرم', Governorate.giza),
  faisal('فيصل', Governorate.giza),
  dokki('الدقي', Governorate.giza),
  mohandessin('المهندسين', Governorate.giza),
  agouza('العجوزة', Governorate.giza);

  final String label;
  final Governorate governorate;
  const Area(this.label, this.governorate);

  static List<Area> forGovernorate(Governorate gov) {
    return values.where((a) => a.governorate == gov).toList();
  }
}