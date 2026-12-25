# Step 11 Prototype — Local Notifications (`notifications/`)

## Purpose

Validate local-only reminder scheduling logic, quiet-hour suppression, hydration target cutoff, timezone/reboot rescheduling requirements, Android API-level constraints, and iOS's hard 64 pending notification cap using `flutter_local_notifications` research + an isolated Dart CLI simulator.

## Prerequisites & Setup

- Dart SDK `3.14.4` (via `C:\src\flutter\bin\dart.bat`)
- Zero external pub dependencies required for the scheduling simulator.

## Test Data

Synthetic profiles (`prof-1` through `prof-5`), each configured with:
- 6 hydration reminders (`09:00`–`19:00` every 2 hours)
- 5 weekday workout reminders (`Mon–Fri 07:30`)
- 3 daily meal reminders (`08:00`, `13:00`, `20:00`)
- 1 daily reflection prompt (`21:15`) + 1 sleep wind-down prompt (`21:45`)
- Quiet hours: `22:00–07:00` (overnight wrap)

## Exact Execution Instructions

```powershell
C:\src\flutter\bin\dart.bat run "V:\Obsidien\Vaults\agy\agy\Project\local projects\ASCEND App\tools\prototypes\notifications\simulate_schedule.dart"
```

## Expected vs. Actual Results

| Check | Expected | Actual (Executed `2026-12-25`) |
| :--- | :--- | :--- |
| Hydration cutoff after goal met | 6 hydration alerts suppressed | `normal=16` → `target met=10` (`6` suppressed) |
| Multi-profile iOS 64-limit | Detect threshold breach | `1–4` profiles (`16–64`) fit; **`5` profiles (`80`) EXCEEDS iOS 64 cap** |
| Profile delete cleanup | Only deleted profile's ID range cleared | `before=32` → `remaining prof-2 only=16` |
| Timezone change shift | Wall-clock time must re-project | Fixed UTC instant (`03:30Z` = `09:00 IST`) drifts `5h30m` on shift; must re-register local wall time |

## Native Configuration Audited (`flutter_local_notifications` latest verified `^23.2.0` / check lockfile at integration)

### Android (`AndroidManifest.xml`)
- `POST_NOTIFICATIONS` (Android 13+ / API 33+ runtime prompt — explain purpose before requesting)
- `RECEIVE_BOOT_COMPLETED` + `ScheduledNotificationBootReceiver` (`BOOT_COMPLETED`, `MY_PACKAGE_REPLACED`, `QUICKBOOT_POWERON`) for reboot persistence
- `ScheduledNotificationReceiver`
- **Exact alarm policy decision:** Default to **inexact** reminders (`AndroidScheduleMode.inexactAllowWhileIdle`) for hydration/meals/workouts/reflection to avoid Play Store policy friction and battery drain. Only evaluate `SCHEDULE_EXACT_ALARM` (Android 14+ requires explicit runtime permission) for active in-workout rest timers if needed. Do **not** declare `USE_EXACT_ALARM` (restricted to alarm clock/calendar core apps).
- **OEM battery optimization:** Xiaomi, OnePlus, Oppo, Vivo, and Samsung aggressively restrict background alarms in Doze/battery-saver modes — **never** promise exact-second delivery on every device.

### iOS (`UNUserNotificationCenter`)
- **Hard cap:** 64 pending scheduled local notifications app-wide. **Architectural mitigation required:** With up to 5 profiles, either schedule reminders **only for the active profile** or collapse repeating hydration alerts into a compact active rolling queue rather than 5×16=80 static triggers.
- **Runtime testing status:** **`NOT TESTED`** (Windows host; macOS/Xcode required).

## Known Limitations

- Real Android `AlarmManager` delivery under Doze mode, OEM battery killing, and actual device reboot were **not** tested on a physical Android device in this CLI simulation.
- iOS `UNUserNotificationCenter` permissions and delivery are **`NOT TESTED`** (Windows host).

## Conclusion

**`PARTIAL`** — Scheduling policy, hydration cutoff, profile ID-range isolation, quiet hours, and the iOS 64-limit breach condition are verified via simulation (`PASS`). Native Android device delivery/reboot and iOS runtime validation remain **`NOT TESTED`** pending emulator/device and macOS/Xcode access.
