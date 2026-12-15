# DK Health Manager 0.2.0
DK Softworks | 40-plus workout and health companion | Operation 50

## Native Flutter foundation
Dart + Flutter, Linux first. The former HTML prototype is preserved in Git history at e46bd85. No HTML, JavaScript or Electron application interface. No accounts, telemetry, network service or personal health records in the repository.

- Fixed seven-day programme: two gentle strength days in Reawakening; four alternating strength days in Foundation. Walking, mobility and recovery as tolerated.
- 20 exercise definitions with purpose, instructions and easier options. Five draft looping exercise sketches; not validated anatomical demonstrations. More advanced dumbbell exercises are reference entries only.
- Guided sessions, optional 60-second rest timer, shortened workouts, symptom stop, partial logging and conservative same-muscle recovery check.
- Local SQLite database: walking laps, tracker distance, steps, duration, weight, waist, training history and optional profile.
- Three basic chronological trend charts, using only recorded data.
- Explicit Foundation selection after six comfortable full strength days; not automatic or a medical clearance. No progression beyond Foundation yet.

## Build on Linux
Install a stable Flutter SDK with Dart >=3.10 and Linux desktop prerequisites. See https://docs.flutter.dev/platform-integration/linux/setup.

```bash
bash maintenance/build_linux.sh
```

The script generates the Linux runner if absent, resolves dependencies, analyzes, tests and compiles. It does not install system packages. Build-time network access may be required. Keep the entire release bundle together. SQLite uses sqlite3 3.x native build hooks. Native dependency bundling still needs verification.

## Status and limitations
Source migration only; Flutter/Dart SDK unavailable in the authoring environment. No successful compile, analyzer run, unit test run or standalone executable is claimed. Dependency resolution, generated Linux runner and runtime testing are pending.
SQLite data is not encrypted. Old browser data stays in its original storage. Legacy backup import and new in-app export/restore are pending; retain old exports. Profile values are entered locally and not hardcoded.
 
## Roadmap
1. Compile and validate Linux build; restore backup/export and browser migration; dependency lock and native bundle audit.
2. Expand and review animated exercise encyclopedia, anatomy map and complete muscle coverage.
3. Personalised progressive training and recovery, controlled kettlebell-inspired dumbbell curriculum, walking milestones.
4. Voice coaching, complex date-based interactive charts, nutrition, hydration and sleep.
5. Standalone Linux release, tablet/TV layout and later mobile/desktop platforms.

General fitness guidance only. Persistent pain or unexplained breathlessness warrants medical assessment. Severe breathlessness, fainting or chest pain warrants emergency care. Progress according to comfort and recovery, not deadlines.
