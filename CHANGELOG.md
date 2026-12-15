# Changelog
## 0.4.1
- Fix the readiness widget test viewport: the default small test surface did not mount the Start control below the animated demonstration and readiness panel.
- Verify the Start and Stop state transitions and enabled Save control in the test. Restore the test viewport and dispose widgets before closing SQLite.
- Keep all build gates and application readiness behavior unchanged. 0.4.0 local analyzer reported informational notices only; the corrected test and native build still require execution.

## 0.4.0
- Inline readiness, count-up timer controls, preparation/rest options, optional local sound cues, full assessment sketch coverage, separate-side entry and transactional result saves.
- Initial baseline-derived one-set targets, light versions of the same movements, dated four-week Sunday-first calendar, comparable first/latest results and reassessment prompt.
- Preserve prior local records. Native compile and runtime tests pending.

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
