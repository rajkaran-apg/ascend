---
title: Notifications and Settings Flows
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - ux
  - notifications
  - settings
  - milestone-8
---

# Notifications & Settings Flows (`S-55`–`S-60`)

## Purpose

Covers local reminder customization, permission-denied recovery, Settings hierarchy, backup/restore, privacy explanations, and About screens.

## 1. Notifications & Quiet Hours Hub (`S-56`)
- **Top OS Status Card:**
  - *Enabled:* Normal calm controls.
  - *Permission denied:* Clear amber info card (*"Notifications are turned off in device settings. ASCEND works normally without them."*) + **Open device settings** button.
  - *Global in-app pause:* Master **Pause all reminders** toggle (useful during travel/exams!).
- **Category Rows (all 100% local, independently toggleable):**
  - **Hydration:** Interval / times, active window, *Auto-pause once daily goal reached* (default ON).
  - **Workouts:** Training days & preferred time.
  - **Meals:** Optional breakfast/lunch/dinner check-ins.
  - **Sleep / Wind-down:** Optional calm evening prompt.
  - **Daily Reflection:** Optional evening prompt (neutral lock-screen wording).
- **Quiet Hours:** Global Do-Not-Disturb window (e.g., `22:00 – 07:00`) respected by every category.
- **Anti-spam rule:** Honest note that Android battery managers may delay reminders (never promise exact-to-the-second delivery!). Zero guilt/shame reminder copy!

## 2. Settings Hierarchy (`S-57`)
- **Appearance:** Theme (`System`, `Dark`, `Light`), Reduced Transparency fallback toggle.
- **Language & Units:** Language *(provisional — English default)*, Units (`Metric` / `Imperial`), Week Start (`Monday` / `Sunday`).
- **Companion & Home:** Character Mode (`Standard` / `Minimal — hide characters`), Customize Home (`S-14`).
- **Privacy & Security:** Profile Protection (`S-11`), App-Switcher Privacy Blur toggle, Local Data Explanation (`S-04`).
- **Data Ownership (`S-58`):** Smart Plan Import (`S-15`), Export Reports (`S-54`), Create Encrypted Backup (`.ascendbak`), Restore Encrypted Backup, Delete Profile (`S-59`).
- **About & Legal (`S-60`):** Privacy Policy summary (bundled offline + external URL once live), Terms of Use, Health & Fitness Disclaimers, Open-Source Licenses (`showLicensePage`), **ASCEND** tagline & version (`0.1.0+1`).

## Security Copy Honesty Rule
- Explain plainly: *"Your database is encrypted on this device with a key stored in Android Keystore / Apple Keychain. If you forget a backup passphrase, ASCEND cannot recover it. No security system can guarantee protection against a rooted/jailbroken device with active malware."*

## Related Documents
- [[NOTIFICATIONS]]
- [[profile-management-flows]]
- [[05-insights-settings-states]]
