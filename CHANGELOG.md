# Changelog
## 0.3.1
- Fix missing closing parenthesis in the assessment screen discovered by the first local analyzer run.
- Treat analyzer informational notices as nonfatal while retaining errors, warnings and tests as build gates. Keep existing Material imports for compatibility.
- Native build and runtime verification pending.

## 0.3.0
- Add first-launch 24-item fitness assessment, count-up stopwatch, manual results, local history and resume.
- Reassessment available from dashboard. Existing schedule unchanged; adaptive prescription and monthly cycle remain pending.
- Source only; native compilation and runtime tests not executed.

## 0.2.0
- Native Dart and Flutter source replaces temporary browser UI.
- SQLite persistence, fixed two-phase training, 20 exercise definitions, five draft animations, guided sessions and three charts.
- Linux build script and tests supplied, not executed.
- Pending: compile, test, backup migration, anatomy review and standalone packaging.

## 0.1.0
- Initial offline HTML prototype; 11 exercises, fixed schedule, walking and measurement logs.
