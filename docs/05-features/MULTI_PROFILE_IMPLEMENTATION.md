---
title: Multi-Profile Management Implementation (Step 13)
project: ASCEND
status: Implemented
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - profiles
  - security
  - step-13
---

# Secure Multi-Profile Management — Step 13

## Purpose

Documents ASCEND's **actually implemented** offline multi-profile management system inside `app/mobile/lib/features/profiles/`, built directly on top of Step 12's encrypted Drift/`sqlite3mc` foundation.

## Architecture & Source Files

- **Domain (`lib/features/profiles/domain/`):**
  - `profile_models.dart` — `AvatarOption` (4 geometric Milestone 10 palettes), `ProfileSummary`, `ProfilePreferences`, `ProfileDetails`, `ProfileFailure`, `PinVerificationResult`, `BiometricOutcome`, `ProfileValidators`.
  - `profile_management_repository.dart` — Clean contract for list/get/create/update/setActive/delete.
- **Data & Security (`lib/features/profiles/data/`):**
  - `drift_profile_management_repository.dart` — Adapts Step 12's encrypted `ProfileRepository` (no duplicated SQL/schema).
  - `profile_pin_service.dart` — Per-profile salted RFC 9106 **`Argon2id`** PIN hash (`19 MiB`, `2 it`, `1` lane, `32 B` output) stored strictly inside `SecureKeyStore` (`ascend.profile.pin.v1.<profileId>`), constant-time comparison, persistent progressive cooldowns (`15s → 30s → 60s → 300s`). **Never stores plaintext PINs.**
  - `biometric_auth_service.dart` — `BiometricAuthService` abstraction + `LocalAuthBiometricService` (`local_auth 3.0.4`, Android `BiometricPrompt` / iOS Face ID & Touch ID, `biometricOnly: true`, `persistAcrossBackgrounding: true`).
- **Presentation & State (`lib/features/profiles/presentation/`):**
  - `profile_providers.dart` — `ProfileSessionNotifier` with monotonic `_switchToken` (rejects stale concurrent switches), clears `activeProfileIdProvider` immediately on switch/lock/delete, enforces PIN lock on app restart and backgrounding (`AscendApp` `WidgetsBindingObserver`).
  - `profile_list_screen.dart` (`S-10`), `create_edit_profile_screen.dart` (`S-05`/`S-11`), `pin_setup_screen.dart`, `pin_unlock_screen.dart` (`S-12`), `widgets/profile_avatar_widget.dart`, `widgets/delete_profile_dialog.dart` (`S-59`).
- **Routing & Platform Config:**
  - `app_router.dart`: `/profiles`, `/profiles/create`, `/profiles/:id/edit`, `/profiles/:id/pin-setup`, `/profiles/:id/unlock`.
  - `MainActivity.kt`: switched to `FlutterFragmentActivity()` (required by `local_auth`).
  - `AndroidManifest.xml`: added `android.permission.USE_BIOMETRIC`.
  - `ios/Runner/Info.plist`: added `NSFaceIDUsageDescription`.

## Implemented Behavior vs. Honest Security Limitations

| Capability | Implementation | Honest Limitation |
| :--- | :--- | :--- |
| **Offline creation / duplicate names** | UUIDv4 unique IDs + non-blocking duplicate-name hint + atomic default settings | No email, phone, or cloud recovery |
| **Profile switching** | Clears `activeProfileIdProvider` immediately + monotonic `_switchToken` discards stale results | Depends on future features scoping queries via `activeProfileIdProvider` |
| **Optional PIN lock** | Salted **`Argon2id`** + constant-time compare + persistent cooldowns (`15/30/60/300s`) | **Short 4–8 digit PINs have small search space (`10^4–10^8`)**; acts strictly as a **local privacy lock gate**, NOT separate per-profile DB encryption (whole DB shares the 256-bit DEK). **No hidden recovery PIN or bypass exists.** |
| **Biometric unlock** | Native OS prompt via `local_auth 3.0.4`; requires PIN first; graceful cancel/unavailable handling | iOS Face ID/Touch ID **`NOT TESTED`** (Windows host); ASCEND never stores biometric data |
| **Profile deletion** | Checkbox-gated confirmation dialog listing permanent loss; transaction cascade delete + clears PIN key material + resets active scope | No undo/cloud recovery; other profiles stay intact |

## Implemented vs. Planned

- **Implemented in Step 13:** Full local profile CRUD, safe switching, optional `Argon2id` PIN gate, optional native biometric adapter, background/restart auto-lock, Dark/Light accessible UI, `29/29` passing tests.
- **NOT yet implemented:** Nutrition/hydration/workout/sleep/reflection/achievement/report/Smart Import UI features, `.ascendbak` export/restore UI, OS notification cancellation hooks & widget snapshot cleanup on profile delete (when those features land), real Android device BiometricPrompt testing, and iOS Xcode validation (`NOT TESTED`).

## Related Documents

- [[MULTIPLE_PROFILES]]
- [[PROFILE_DATA_ISOLATION]]
- [[PRODUCTION_DATABASE_IMPLEMENTATION]]
- [[KEY_MANAGEMENT_ARCHITECTURE]]
- [[profile-management-flows]]
