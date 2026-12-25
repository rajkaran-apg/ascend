---
title: Proposed Entity Relationships
project: ASCEND
status: Proposed
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - project-documentation
  - database
  - step-4
---

# Proposed Entity Relationships

## Purpose

Evaluates every candidate entity listed in the Step 4 brief — deciding which should be **separate tables**, **shared/merged tables**, or **derived queries/views** to avoid table bloat while preserving integrity, isolation, and historical accuracy. **Conceptual design only — no Drift table code exists yet.**

## Entity Evaluation Matrix (Avoiding Unnecessary Tables)

### 1. Profile Management
| Candidate | Recommendation | Rationale |
| :--- | :--- | :--- |
| `Profile` | **Table (`profiles`)** | Root owner (`id` ULID/UUID, `display_name`, `avatar_key`, `league_opt_in`, `created_at`) |
| `ProfilePreferences` | **Table (`profile_preferences`)** | 1:1 with `profiles`: units, theme override, character mode, active targets, quiet hours, reminder toggles |
| `ProfileSecuritySettings` | **Merge into `profiles` / `profile_preferences` + Keystore** OR small 1:1 table | Keep non-secret lock flags (`lock_enabled`, `biometric_enabled`, `failed_attempts`, `locked_until`); store salted PIN hash metadata securely via `flutter_secure_storage` or protected table — never plaintext! |

### 2. Nutrition
| Candidate | Recommendation | Rationale |
| :--- | :--- | :--- |
| `Food` | **Table (`foods`)** | `profile_id` nullable (`NULL` = read-only seed catalog; set = profile's custom food). Nullable nutrient columns preserve *unknown* values without inventing `0`! |
| `FoodServing` | **Table (`food_servings`)** | 1:N serving units per food (e.g., `1 bowl = 250g`, `1 slice = 30g`, `100g` base) |
| `MealPlan` | **Table (`meal_plans`)** | Reusable named plan/day template owned by `profile_id` |
| `PlannedMealItem` | **Table (`planned_meal_items`)** | Items inside a `MealPlan` (slot, `food_id`, `serving_id`, `quantity`, notes) |
| `ConsumedMealItem` | **Table (`consumed_meal_items`)** | **Separate from planned!** Actual intake with `local_date_key`, `logged_at_utc`, meal slot, quantity, **plus snapshot nutrients** so editing a custom food later doesn't silently rewrite history |
| `Meal` / `NutritionRecord` | **Derived View / Grouping** | Grouping `consumed_meal_items` by `(profile_id, local_date_key, meal_slot)` eliminates redundant parent/summary tables that can drift out of sync! *(Revisit only if meal-level notes/photos require a `meal_logs` header.)* |

### 3. Hydration
| Candidate | Recommendation | Rationale |
| :--- | :--- | :--- |
| `HydrationGoal` | **Table (`hydration_goals`)** | Effective-dated targets (`effective_from_date`, `target_ml`, `healthy_cap_ml`) so changing today's goal doesn't distort last month's adherence! |
| `HydrationEntry` | **Table (`hydration_entries`)** | Timestamped actual intake (`amount_ml`, `local_date_key`, `logged_at_utc`, optional label) |
| `HydrationReminderSettings` | **Table (`notification_schedules`)** (shared across pillars) | One clean shared schedule table (`profile_id`, `category`, `enabled`, `config_json`, `os_ids`) avoids duplicating reminder tables across hydration/workout/sleep/reflection |

### 4. Workouts
| Candidate | Recommendation | Rationale |
| :--- | :--- | :--- |
| `Exercise` | **Table (`exercises`)** | `profile_id` nullable (seed vs. custom), type (`weighted`, `bodyweight`, `timed`, `cardio`), primary focus, instructions/notes |
| `WorkoutPlan` | **Table (`workout_plans`)** + planned items (`workout_plan_items`) | Reusable splits/templates separate from actual history |
| `WorkoutSession` | **Table (`workout_sessions`)** | Actual session header (`status`: `in_progress`/`completed`/`discarded`, `local_date_key`, `started_at`, `ended_at`, `workout_plan_id` nullable, `notes`) |
| `WorkoutExercise` | **Table (`workout_exercises`)** | Ordered exercises performed in a session (with exercise-name snapshot for deleted custom exercises) |
| `WorkoutSet` | **Table (`workout_sets`)** | `set_order`, `set_type`, `reps`, `weight_kg` (canonical), `duration_sec`, `rest_sec`, `completed`, `notes` |
| `WorkoutHistory` | **Derived Query / View** | Simply `workout_sessions` filtered by `status = 'completed'` — **no duplicate history table** |

### 5. Sleep & Recovery
| Candidate | Recommendation | Rationale |
| :--- | :--- | :--- |
| `SleepRecord` | **Table (`sleep_records`)** | `local_date_key` (attributed to wake date by default), `bedtime_utc` nullable, `wake_utc` nullable, `duration_min`, `notes` — **no fabricated sleep-stage columns** |
| `RecoveryRecord` | **Merge or 1:1 Table (`recovery_records`)** | Either columns on daily check-in or compact 1:1 table (`subjective_energy`, `soreness`, `readiness_note`, `local_date_key`). Separate table keeps optional quick sleep logging decoupled from optional soreness check-in |

### 6. Reflection
| Candidate | Recommendation | Rationale |
| :--- | :--- | :--- |
| `DailyReflection` | **Table (`daily_reflections`)** | Strictly isolated private notes (`local_date_key`, optional prompt ref, `content`, optional non-clinical mood tag, `updated_at`) |
| `ReflectionPrompt` | **Seed JSON Asset or Read-Only Table** | Small curated static prompt list bundled locally; no need for a heavy user-editable table unless custom prompts are added |

### 7. Discipline
| Candidate | Recommendation | Rationale |
| :--- | :--- | :--- |
| `RestDayConfiguration` | **Table (`rest_day_entries`)** | Explicit planned rest/recovery dates (`profile_id`, `local_date_key`, `reason_type`, `note`) so rest is a first-class positive state |
| `DisciplineCalendarEntry` / `DailyCompletionRecord` | **Derived Query / Optional Cache** | Computed deterministically from `consumed_meal_items`, `hydration_entries`, `workout_sessions`, `sleep_records`, `daily_reflections`, and `rest_day_entries`. Prevents stale drift after historical edits! |

### 8. Achievements & Local Rankings
| Candidate | Recommendation | Rationale |
| :--- | :--- | :--- |
| `AchievementDefinition` | **Static Seed Registry / Table** | Bundled definitions with healthy criteria rules & transparent descriptions |
| `ProfileAchievement` | **Table (`profile_achievements`)** | `(profile_id, achievement_id)` unique unlocked record (`unlocked_at`, `progress_value`) |
| `LocalLeague` | **Implicit Single Device League (or lightweight config)** | One on-device league scope across opted-in profiles — no multi-league server tables needed in v1.0 |
| `ScoreRecord` / `RankingSnapshot` | **Derived Deterministic Computation (+ optional period cache)** | Recomputed from capped daily adherence rules (`ADR-014`); optional `ranking_snapshots` only for closing past weeks/months if performance or historical stability requires it |

### 9. Smart Import
| Candidate | Recommendation | Rationale |
| :--- | :--- | :--- |
| `ImportJob` | **Table (`import_jobs`)** | Tracks file type, source hash/metadata (no raw file blob in DB!), target (`nutrition`/`workout`), status (`draft`/`approved`/`cancelled`/`failed`), timestamps |
| `ImportReviewItem` | **Table (`import_review_items`)** | Holds extracted JSON draft payload, `confidence_flag`, `warnings_json`, `user_edited`, `resolution` (`pending`/`approved`/`discarded`) |
| `ImportedDocument` | **Merge metadata into `ImportJob`** | Raw temporary file lives only in app-private cache during review and is deleted on completion/cancel — zero redundant blob table! |
| `ExtractedPlan` / `ImportApprovalRecord` | **Fold into `ImportJob` + `ImportReviewItem`** | `approved_at` + target record IDs on `import_jobs` / `import_review_items` gives full audit provenance without 2 extra tables |

### 10. Reporting
| Candidate | Recommendation | Rationale |
| :--- | :--- | :--- |
| `ReportConfiguration` | **Optional lightweight preference / table** | Default report preferences (units, include/exclude reflections default `false`) |
| `ExportHistory` | **Optional / Deferred (`export_history`)** | Store metadata only (date range, type, format, timestamp) — never duplicate full exported report text |

## High-Level Conceptual ER Diagram

```mermaid
erDiagram
    PROFILES ||--|| PROFILE_PREFERENCES : has
    PROFILES ||--o{ HYDRATION_GOALS : sets
    PROFILES ||--o{ HYDRATION_ENTRIES : logs
    PROFILES ||--o{ NOTIFICATION_SCHEDULES : configures
    PROFILES ||--o{ FOODS : owns_custom
    FOODS ||--o{ FOOD_SERVINGS : has
    PROFILES ||--o{ MEAL_PLANS : owns
    MEAL_PLANS ||--o{ PLANNED_MEAL_ITEMS : contains
    FOODS ||--o{ PLANNED_MEAL_ITEMS : references
    PROFILES ||--o{ CONSUMED_MEAL_ITEMS : logs
    FOODS ||--o{ CONSUMED_MEAL_ITEMS : snapshots
    PROFILES ||--o{ EXERCISES : owns_custom
    PROFILES ||--o{ WORKOUT_PLANS : owns
    PROFILES ||--o{ WORKOUT_SESSIONS : logs
    WORKOUT_SESSIONS ||--o{ WORKOUT_EXERCISES : includes
    WORKOUT_EXERCISES ||--o{ WORKOUT_SETS : contains
    PROFILES ||--o{ SLEEP_RECORDS : logs
    PROFILES ||--o{ RECOVERY_RECORDS : logs
    PROFILES ||--o{ DAILY_REFLECTIONS : writes
    PROFILES ||--o{ REST_DAY_ENTRIES : marks
    PROFILES ||--o{ PROFILE_ACHIEVEMENTS : earns
    PROFILES ||--o{ IMPORT_JOBS : starts
    IMPORT_JOBS ||--o{ IMPORT_REVIEW_ITEMS : stages
```

## Key Modeling Standards (Proposed)

- **Primary keys:** ULID / UUIDv4 text keys (collision-free across future backup merge/import!).
- **Canonical units:** `g`, `ml`, `kg`, `sec`, `min`, `kcal`. Convert to imperial/glasses solely for display.
- **Nullability honesty:** Nullable nutrient/metric columns distinguish *unknown* from *measured zero*.
- **UTC + Local Day Key:** Store `event_at_utc` (int epoch ms) **plus** `local_date_key` (`TEXT`, `YYYY-MM-DD`) on all daily logs.

## Related Documents

- [[DATABASE_OVERVIEW]]
- [[DATA_MODEL_REQUIREMENTS]]
- [[PROFILE_DATA_ISOLATION]]
- [[HISTORICAL_DATA_INTEGRITY]]
- [[SMART_IMPORT_ARCHITECTURE]]
