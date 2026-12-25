---
title: ASCEND Dashboard
project: ASCEND
status: Draft
created: 2026-12-25
updated: 2026-12-25
tags:
  - ascend
  - obsidian
  - dashboard
---

# ASCEND — Project Dashboard

> *Eat with discipline. Train with purpose. Become unstoppable.*
>
> Offline-first personal fitness, nutrition, hydration, discipline, and self-improvement mobile app.

---

## 1. Project Overview

- [[PROJECT_VISION]] — Product identity, vision, and long-term direction
- [[PRODUCT_OVERVIEW]] — Summary of the 12 core pillars
- [[PROJECT_GOALS]] — Goals and proposed success metrics
- [[PROJECT_SCOPE]] — In scope, proposed phasing, and out of scope
- [[TARGET_AUDIENCE]] — Broad audience (~12–65) and segment notes
- [[PRODUCT_PRINCIPLES]] — Non-negotiable product trade-off rules
- **Requirements:** [[FUNCTIONAL_REQUIREMENTS]] · [[NON_FUNCTIONAL_REQUIREMENTS]] · [[USER_ROLES_AND_PROFILES]] · [[USER_JOURNEYS]] · [[FEATURE_REQUIREMENTS]]

## 2. Current Milestone

- **Active Workspace Hub:** [[PROJECT_STATUS]]
- **Milestone Tracker:** [[MILESTONE_TRACKER]]
- **Current Step:** Step 13 — Secure Multi-Profile Management (`features/profiles/` CRUD, switching, `Argon2id` PIN + `local_auth` biometrics, Dark/Light UI, `29/29` tests pass; see [[MULTI_PROFILE_IMPLEMENTATION]])
- **Previous Steps:** Step 1 (`94eeab7`) · Steps 2–5 (Docs, Rules, Arch, Git) · Step 6 (Flutter `3.50.4`) · M7–M10 (Design, UX, Mockups, Assets) · Step 11 (Feasibility) · Step 12 (Encrypted DB)
- **Next Step:** Owner review of Step 13 → onboarding + main app shell / core tracking MVP (Hydration, Nutrition, or Workouts)

## 3. Development Roadmap

- [[Project/local projects/ASCEND App/obsidian/DEVELOPMENT_ROADMAP|Obsidian Development Roadmap]] — Workspace stage summary
- [[Project/local projects/ASCEND App/docs/10-development-log/DEVELOPMENT_ROADMAP|Full Development Roadmap (Docs)]] — Detailed phased roadmap
- [[ANDROID_RELEASE_PLAN]] · [[IOS_RELEASE_PLAN]] · [[RELEASE_CHECKLIST]] · [[VERSIONING_STRATEGY]]
- **Git & GitHub:** [[GIT_BRANCHING_STRATEGY]] · [[GIT_COMMIT_CONVENTIONS]] · [[AI_GIT_SAFETY_RULES]] · [[GITHUB_REPOSITORY_PROTECTION]] · [[CI_CD_STRATEGY]] · [[REPOSITORY_BACKUP_AND_RECOVERY]]

## 4. Feature Documentation

- **Index:** [[FEATURE_INDEX]]
- **Core Tracking:** [[NUTRITION]] · [[HYDRATION]] · [[WORKOUTS]] · [[SLEEP_AND_RECOVERY]] · [[DAILY_REFLECTION]] · [[DISCIPLINE_CALENDAR]]
- **Intelligence & Portability:** [[SMART_IMPORT]] · [[ANALYTICS_AND_REPORTS]]
- **Identity & Engagement:** [[ACHIEVEMENTS]] · [[LOCAL_LEAGUE_AND_RANKINGS]] · [[MOTIVATIONAL_CHARACTERS]]
- **System & Multi-User:** [[MULTI_PROFILE_IMPLEMENTATION]] · [[MULTIPLE_PROFILES]] · [[HOME_SCREEN_WIDGETS]] · [[NOTIFICATIONS]]

## 5. Architecture Documentation

- **Index:** [[ARCHITECTURE_INDEX]]
- [[SYSTEM_ARCHITECTURE]] · [[TECHNOLOGY_STACK]] · [[TECHNICAL_FEASIBILITY_REPORT]] · [[APPLICATION_ARCHITECTURE]] · [[ARCHITECTURE_PRINCIPLES]]
- [[FEATURE_MODULE_BOUNDARIES]] · [[DEPENDENCY_RULES]] · [[ERROR_HANDLING_ARCHITECTURE]]
- [[STATE_MANAGEMENT_ARCHITECTURE]] · [[NAVIGATION_ARCHITECTURE]] · [[ARCHITECTURE_REVIEW]]
- [[OFFLINE_FIRST_ARCHITECTURE]] · [[LOCAL_DATA_FLOW]] · [[NETWORK_INDEPENDENCE]]
- [[ANDROID_PLATFORM_ARCHITECTURE]] · [[IOS_PLATFORM_ARCHITECTURE]] · [[PLATFORM_INTEGRATION]]
- **Feature Architecture:** [[SMART_IMPORT_ARCHITECTURE]] · [[ANALYTICS_ARCHITECTURE]]

## 6. Database and Security

- **Database:** [[PRODUCTION_DATABASE_IMPLEMENTATION]] · [[DATABASE_OVERVIEW]] · [[PROPOSED_ENTITY_RELATIONSHIPS]] · [[DATA_MODEL_REQUIREMENTS]] · [[PROFILE_DATA_ISOLATION]] · [[DATABASE_MIGRATION_STRATEGY]] · [[HISTORICAL_DATA_INTEGRITY]] · [[LOCAL_DATA_SECURITY]] · [[BACKUP_AND_RESTORE]]
- **Security & Privacy:** [[ENCRYPTION_ARCHITECTURE]] · [[KEY_MANAGEMENT_ARCHITECTURE]] · [[LOCAL_SECURITY_THREAT_MODEL]] · [[SECURE_BACKUP_ARCHITECTURE]] · [[PRIVACY_BY_DESIGN]] · [[DATA_ENCRYPTION]] · [[LOCAL_STORAGE_SECURITY]] · [[PERMISSIONS]] · [[THREAT_MODEL]] · [[SECURITY_REVIEW_CHECKLIST]]

## 7. UI/UX and Branding

- **Index:** [[DESIGN_SYSTEM_INDEX]] · [[DESIGN_SYSTEM_OVERVIEW]]
- **Brand & Assets:** [[brand-identity]] · [[BRAND_IDENTITY_REFERENCE]] · [[app-icon-and-logo-brief]] · [[LOGO_CONCEPT]] · [[APP_ICON_CONCEPT]] · [[mascot-and-character-direction]]
- **Core Specs:** [[design-principles]] · [[color-system]] · [[typography-system]] · [[design-tokens]] · [[TOKEN_REFERENCE]] · [[THEME_SPECIFICATIONS]]
- **Components, Nav & Polish:** [[component-library-specification]] · [[COMPONENT_SPECIFICATIONS]] · [[navigation-design]] · [[accessibility-guidelines]] · [[motion-and-animation-guidelines]]
- **Brand Assets (M10):** [[brand-assets-catalog]] · [[ASSET_MANIFEST]] · [[logo-usage-guidelines]] · [[app-icon-specification]] · [[character-artwork-guidelines]] · [[illustration-guidelines]] · [[icon-library-specification]] · [[asset-optimization-guidelines]] · [[CHARACTER_CONCEPT_SHEETS]]
- **High-Fidelity UI & Mockups (M9):** [[MOCKUP_INDEX]] · [[high-fidelity-ui-overview]] · [[screen-design-specifications]] · [[dashboard-visual-specification]] · [[component-visual-specifications]] · [[dark-theme-specification]] · [[light-theme-specification]] · [[chart-visualization-specification]] · [[interaction-and-animation-specification]] · [[responsive-layout-specification]] · [[flutter-ui-handoff]]
- **UX Flows & Wireframes (M8):** [[WIREFRAME_INDEX]] · [[user-personas]] · [[information-architecture]] · [[navigation-and-screen-inventory]] · [[onboarding-user-flow]] · [[profile-management-flows]] · [[home-dashboard-wireframe]] · [[smart-import-user-flow]] · [[nutrition-user-flows]] · [[hydration-user-flows]] · [[workout-user-flows]] · [[sleep-and-recovery-user-flows]] · [[reflection-user-flow]] · [[discipline-calendar-wireframe]] · [[achievements-and-league-wireframes]] · [[reports-and-analytics-wireframes]] · [[notifications-and-settings-flows]] · [[system-states-and-error-flows]]
- **Step 2 Foundations:** [[DESIGN_PHILOSOPHY]] · [[DESIGN_REQUIREMENTS]] · [[THEME_SYSTEM]] · [[ACCESSIBILITY_REQUIREMENTS]] · [[ANIMATION_GUIDELINES]]

## 8. Legal and Compliance

> Planning documents only — **not legal advice**; all items require qualified professional review.

- [[LEGAL_REQUIREMENTS]] · [[INDIA_DPDP_CONSIDERATIONS]] · [[CHILD_SAFETY_REQUIREMENTS]]
- [[PRIVACY_POLICY_REQUIREMENTS]] · [[TERMS_OF_USE_REQUIREMENTS]]
- [[HEALTH_AND_FITNESS_DISCLAIMERS]] · [[INTELLECTUAL_PROPERTY_GUIDELINES]]

## 9. Testing and Quality Assurance

- [[ARCHITECTURE_TESTING_STRATEGY]] · [[TESTING_STRATEGY]] · [[UNIT_TESTING]] · [[WIDGET_TESTING]] · [[INTEGRATION_TESTING]]
- [[OFFLINE_TESTING]] · [[SECURITY_TESTING]] · [[QUALITY_CHECKLIST]]

## 10. Development Notes

- [[CHANGELOG]] · [[KNOWN_ISSUES]]
- [[DAILY_NOTES_TEMPLATE]] — Template for daily engineering/planning logs
- [[WEEKLY_REVIEW_TEMPLATE]] — Template for weekly milestone reviews
- *(Existing empty subfolders preserved for future notes: `obsidian/architecture-notes/`, `obsidian/changelog/`, `obsidian/development-notes/`, `obsidian/meeting-notes/`, `obsidian/project-dashboard/`, `obsidian/research/`.)*

## 11. Architecture Decisions

- [[DECISION_LOG]] — Workspace decision summary
- [[ADR_INDEX]] — Proposed vs. Approved ADR register
- [[ADR_TEMPLATE]] — Template for new ADRs
- [[OPEN_TECHNICAL_DECISIONS]] — 18 open technical decisions (`OTD-001`–`OTD-018`)

## 12. Research

- [[RESEARCH_INDEX]] — Index of upcoming technical spikes, dataset/IP checks, and UX/legal research topics
