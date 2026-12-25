/// Status of OS-level local notification permission.
enum NotificationPermissionStatus {
  granted,
  denied,
  permanentlyDenied,
  notDetermined,
  unsupported,
}

/// Immutable representation of a locally scheduled notification trigger.
///
/// Copy MUST remain neutral and lock-screen safe (never leak personal weights,
/// meals, journal text, or health details).
class PlannedLocalNotification {
  const PlannedLocalNotification({
    required this.id,
    required this.profileId,
    required this.category,
    required this.title,
    required this.body,
    required this.localHour,
    required this.localMinute,
    required this.weekday, // 1=Mon..7=Sun, or 0=daily
  });

  final int id;
  final String profileId;
  final String category;
  final String title;
  final String body;
  final int localHour;
  final int localMinute;
  final int weekday;
}

/// Abstraction over platform local notification APIs (Android `NotificationManager`
/// / iOS `UNUserNotificationCenter`).
///
/// Zero cloud messaging or push servers. Native plugin binding can be swapped
/// in cleanly without changing domain planners, repositories, or UI.
abstract interface class LocalNotificationGateway {
  /// Whether this gateway delivers real OS notifications on the device.
  bool get supportsNativeDelivery;

  Future<NotificationPermissionStatus> getPermissionStatus();
  Future<NotificationPermissionStatus> requestPermission();

  /// Cancels any previous schedule for [profileId] and schedules [alerts]
  /// atomically to avoid duplicate reminders.
  Future<void> replaceProfileSchedule({
    required String profileId,
    required List<PlannedLocalNotification> alerts,
  });

  /// Cancels every scheduled alert belonging to [profileId] (called on disable
  /// or profile deletion).
  Future<void> cancelProfileSchedule(String profileId);

  Future<List<PlannedLocalNotification>> pendingForProfile(String profileId);
}

/// Safe offline in-memory default adapter used until a native notification
/// plugin (e.g., `flutter_local_notifications`) is approved and verified on
/// physical Android/iOS hardware.
///
/// Honestly reports [supportsNativeDelivery] = `false` so UI never pretends
/// OS-level background alerts are firing before native wiring is complete.
class InMemoryLocalNotificationGateway implements LocalNotificationGateway {
  InMemoryLocalNotificationGateway({
    this.initialPermission = NotificationPermissionStatus.notDetermined,
    this.permissionOnRequest = NotificationPermissionStatus.granted,
  }) : _permission = initialPermission;

  final NotificationPermissionStatus initialPermission;
  final NotificationPermissionStatus permissionOnRequest;
  NotificationPermissionStatus _permission;
  final Map<String, List<PlannedLocalNotification>> _scheduled =
      <String, List<PlannedLocalNotification>>{};

  @override
  bool get supportsNativeDelivery => false;

  @override
  Future<NotificationPermissionStatus> getPermissionStatus() async =>
      _permission;

  @override
  Future<NotificationPermissionStatus> requestPermission() async {
    if (_permission == NotificationPermissionStatus.notDetermined) {
      _permission = permissionOnRequest;
    }
    return _permission;
  }

  @override
  Future<void> replaceProfileSchedule({
    required String profileId,
    required List<PlannedLocalNotification> alerts,
  }) async {
    _scheduled[profileId] = List<PlannedLocalNotification>.unmodifiable(alerts);
  }

  @override
  Future<void> cancelProfileSchedule(String profileId) async {
    _scheduled.remove(profileId);
  }

  @override
  Future<List<PlannedLocalNotification>> pendingForProfile(
    String profileId,
  ) async => _scheduled[profileId] ?? const <PlannedLocalNotification>[];
}
