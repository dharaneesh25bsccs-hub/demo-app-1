# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [720ea84] - 2027-01-01 13:42:43 IST

- **Progression**: `0cfa39f` --> `8f89a8a` --> `720ea84`
- **Old Commit Hash**: `0cfa39f` (changelog commit: `8f89a8a`)
- **New Commit Hash**: `720ea84`
- **Timestamp (IST)**: `2027-01-01 13:42:43 IST`
- **Commit Message**: `feat(auth): add Login, Register, and Forgot Password screens with validation`

### Progression Summary
Added LoginScreen with email, password visibility toggle, Remember Me persistence, loading spinner, and Forgot Password/Register links.
Added paired RegisterScreen, ForgotPasswordScreen, reusable AppValidators, and offline-first AuthProvider backed by SharedPreferences.
Wired /login, /register, and /forgot-password routes plus an Account Sign In/Sign Out card in SettingsScreen.
Added Login widget test (validation, visibility, nav, loading, Remember Me) and fixed footer Wrap layout; analyze (0 issues) and test (4/4) passed.

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2027-01-01__13-01-40.log (1.9 KB, last updated 13:13:11 IST) predates the Prompt 6 auth edits.
No newer keylog file exists in setup/keylogger/Windows/logs/ for this session.
Commit 720ea84 is verified via flutter analyze (0 issues) and flutter test (4/4 passed).

---

## [0cfa39f] - 2027-01-01 13:36:22 IST

- **Progression**: `f3e33e4` --> `652ceb1` --> `0cfa39f`
- **Old Commit Hash**: `f3e33e4` (changelog commit: `652ceb1`)
- **New Commit Hash**: `0cfa39f`
- **Timestamp (IST)**: `2027-01-01 13:36:22 IST`
- **Commit Message**: `feat(nav): add animated splash screen and Home/Progress/Reminders/Settings navigation`

### Progression Summary
Added SplashScreen with circular MindfulMinutes emblem, app name, tagline, and fade/scale animation routing to HomeShell.
Replaced HomeShell bottom navigation with 4 working tabs: Home, Progress, Reminders, and Settings (keeping Timer and History routes intact).
Added ReminderItem, ReminderProvider, SharedPreferences persistence, ProgressScreen daily goal tracker, and Daily Goal selector in Settings.
Expanded widget tests for splash transition, Progress, Reminders persistence, and theme switching; analyze (0 issues) and test (3/3) passed.

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2027-01-01__13-01-40.log (1.9 KB, last updated 13:13:11 IST) predates the Prompt 4 edits.
No newer keylog file exists in setup/keylogger/Windows/logs/ for this session.
Commit 0cfa39f is verified via flutter analyze (0 issues) and flutter test (3/3 passed).

---

## [f3e33e4] - 2027-01-01 13:30:24 IST

- **Progression**: `d5ce156` --> `f3e33e4`
- **Old Commit Hash**: `d5ce156`
- **New Commit Hash**: `f3e33e4`
- **Timestamp (IST)**: `2027-01-01 13:30:24 IST`
- **Commit Message**: `feat(theme): add Material 3 Sage/Pastel/Cream Light and Dark themes`

### Progression Summary
Added Material 3 Sage Green, Pastel Green, Cream, and White light palette plus matching botanical dark theme in app_colors.dart and app_theme.dart.
Created consistent spacing/radius tokens (app_spacing.dart) and tabular-figure typography scale (app_typography.dart).
Added reusable AppCard, SectionHeader, and ThemeModeSelector components and applied them across Dashboard, Timer, History, and Settings screens.
Added widget test confirming Light, Dark, and System mode persistence; flutter analyze passed (0 issues) and flutter test passed (2/2).

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2027-01-01__13-01-40.log (1.9 KB, last updated 13:13:11 IST) records earlier VS Code and Chrome commit-workflow selections.
No newer keylog file was written after 13:13:11 IST during the Prompt 3 theme edits.
Theme changes in commit f3e33e4 are verified via flutter analyze (0 issues) and flutter test (2/2).

---

## [6e03020] - 2027-01-01 13:10:44 IST

- **Progression**: `None (Initial Commit)` --> `6e03020`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `6e03020`
- **Timestamp (IST)**: `2027-01-01 13:10:44 IST`
- **Commit Message**: `chore(template): initial baseline and MindfulMinutes architecture`

### Progression Summary
Committed the Common-Template baseline (root config, docs, assets, apk, and setup agent wiring).
Scaffolded the MindfulMinutes Flutter project (android, web) in Source-Code/ while preserving Source-Code/README.md.
Added Provider and SharedPreferences with clean core, models, providers, services, routes, theme, utils, widgets, and screens layers.
Updated Material imports to package:material_ui/material_ui.dart and passed flutter analyze (0 issues) and flutter test (1 passed).

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2027-01-01__13-01-40.log covers the commit request in VS Code and Chrome.
Earlier session log 2027-01-01__12-54-28.log records git init, git remote add origin, git remote -v, and git status.
Both logs align with this initial baseline and MindfulMinutes architecture commit.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
