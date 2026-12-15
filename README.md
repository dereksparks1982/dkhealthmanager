# DK Health Manager 0.4.1
DK Softworks | 40-plus workout and health companion | Operation 50

## Native Flutter foundation
Dart + Flutter, Linux first. The former HTML prototype is preserved in Git history at e46bd85. No HTML, JavaScript or Electron application interface. No accounts, telemetry, network service or personal health records in the repository.

- Fixed seven-day programme: two gentle strength days in Reawakening; four alternating strength days in Foundation. Walking, mobility and recovery as tolerated.
- 20 exercise definitions with purpose, instructions and easier options. Five draft looping exercise sketches; not validated anatomical demonstrations. More advanced dumbbell exercises are reference entries only.
- Guided sessions, optional 60-second rest timer, shortened workouts, symptom stop, partial logging and conservative same-muscle recovery check.
- Local SQLite database: walking laps, tracker distance, steps, duration, weight, waist, training history and optional profile.
- Three basic chronological trend charts, using only recorded data.
- Explicit Foundation selection after six comfortable full strength days; not automatic or a medical clearance. No progression beyond Foundation yet.

## Assessment source (0.3.0)
- First-launch guided assessment with 24 curated tests for returning adults; one count-up timed set per test, manual reps or distance, hold duration, load, side and stop reason. Skip and resume across days; previous records retained. Readiness is required before timing. Existing five draft demonstrations are reused; other tests have written cues. No mandatory exhaustion.
- Assessment history and manual reassessment entry added. Automatic workout prescription, monthly scheduling, separate bilateral test prompts, advanced comparisons and full animation coverage remain pending. No personal data committed.

## Assessment and training upgrade (0.4.0)
- First-run readiness review now lives in the assessment. Large count-up controls, optional preparation and rest timers, optional local start/stop cues (sound depends on installed playback utilities), 24 test sketches, and optional left/right testing. Existing assessment IDs and SQLite history are preserved.
- Conservative starting one-set targets from matching exercise, side and load baselines; unusable or incompatible tests are deferred, untested movements retain gentle defaults when appropriate. Full and lighter sessions share a focus. Dated Sunday-first four-week calendar, comparable first/latest results and 28-day retest prompt. Existing recovery and phase gates retained. Still not a fully adaptive progression or complete muscle-coverage engine.
- Illustrations remain schematic, not validated anatomical demonstrations. Local build and runtime verification of 0.4.0 pending.

## Build on Linux
Install a stable Flutter SDK with Dart >=3.10 and Linux desktop prerequisites. See https://docs.flutter.dev/platform-integration/linux/setup.

```bash
bash maintenance/build_linux.sh
```

The script generates the Linux runner if absent, resolves dependencies, analyzes, tests and compiles. It does not install system packages. Build-time network access may be required. Keep the entire release bundle together. SQLite uses sqlite3 3.x native build hooks. Native dependency bundling still needs verification.

## Status and limitations
Source migration only; Flutter/Dart SDK unavailable in the authoring environment. No successful compile, analyzer run, unit test run or standalone executable is claimed. Dependency resolution, generated Linux runner and runtime testing are pending.
SQLite data is not encrypted. Old browser data stays in its original storage. Legacy backup import and new in-app export/restore are pending; retain old exports. Profile values are entered locally and not hardcoded.
 
## Roadmap (planning decisions recorded 2026-12-14)

All items below are planned, not implemented unless explicitly listed above. Keep Dart/Flutter, Linux first, local-first storage, one main branch and Operation 50. Preserve the existing application and workflows.

### 1. Native foundation and data integrity
- Compile, analyze and test the Linux build; validate native dependency bundling and lock dependencies.
- Restore backup/export and legacy browser migration; retain existing local records.
- Keep personal assessment data, measurements, photographs and history out of the public repository.

### 2. First-run fitness assessment and baseline engine
- First launch opens a guided assessment, one exercise at a time, with a demonstration, technique instructions, equipment and exercise variation selection, and a user-controlled start/stop stopwatch.
- Build a comprehensive, curated assessment catalog (initial planning estimate: 40–50 entries), not a handful of generic questions. Cover traditional calisthenics, dumbbell movements, core/stability, functional strength, mobility, balance, walking and standing endurance. Include push-ups and modified variations, sit-ups/crunches where comfortable, squats/chair stands, calf raises, planks, bird dogs, dead bugs, bridges, curls, presses, supported rows, raises, triceps, grip and carries.
- **Primary repetition-test rule:** No predetermined repetition quota or countdown. Press Start, perform controlled repetitions until comfortable technical fatigue, press Stop, then manually enter completed repetitions. The elapsed time and count together form the exercise-specific baseline. Example (illustrative, not personal data): 20 push-ups in 60 seconds. Do not substitute a fixed 60-second test or a race to 20 reps.
- Record exercise ID, variation, repetitions, elapsed seconds, load (including per-dumbbell weight and units when relevant), side where relevant, date, perceived difficulty and optional discomfort/stop reason. For holds, record comfortable hold duration; for walking/carries, include distance and load where applicable; use suitable mobility/balance measurements rather than forcing repetition metrics.
- Allow zero reps, skipped tests, substitutions, early stop, adequate rest, pause/resume and completion across several days. Never require pain, unsafe speed or complete muscular failure; stop before form deteriorates. No forced testing or progression when symptoms or recovery make it inappropriate.
- Store each exercise baseline independently; use conservative, transparent rules to propose starting sets, repetitions, resistance and exercise variation. Do not infer strength solely from repetition speed. Account for exercise-specific capacity, equipment, technique, recovery and user feedback. If data are missing, start conservatively or defer the recommendation.
- Offer reassessment every 28 days, optionally spread across days, using comparable variation/load/form and conditions; preserve original and all subsequent results. Compare repetitions, time, load and endurance separately and show trends without rewarding rushed form.

### 3. Operation 50 monthly training and functional goals
- Fixed Sunday-first, seven-day calendar with a structured 28-day cycle. Saturday remains a scheduled day with optional lighter/recovery activity, not a mandatory rest day; allow rest when needed. No seven consecutive hard strength sessions.
- Every day has a full and lighter version with the same intended focus, or an appropriate recovery alternative. User chooses according to energy and comfort; lighter sessions count as participation. No random daily workouts or punitive streak resets.
- Systematically cover all major trainable muscle groups and relevant smaller stabilizers across the cycle; maintain an explicit muscle-to-exercise coverage map and report gaps. Do not claim that every anatomical muscle can be isolated.
- Prioritize core, trunk and lower-back endurance, hips, glutes, legs, postural stability and practical standing tolerance (e.g. cooking), while retaining real strength workouts and whole-body training.
- Separate movement-break reminders from workouts; support daily walking, laps, distance, steps, pace, duration and milestones. Track practical function, standing comfort, balance and mobility.
- Support progressive overload, substitutions, recovery-aware scheduling, appropriate rest, and controlled dumbbell/kettlebell-inspired exercises. Retain the Reawakening/Foundation progression and extend it deliberately, with no automatic forced advancement.
- Six-year Operation 50 horizon: evolve the curriculum as capacity improves; preserve longitudinal personal records, measurements and optional private progress photographs.

### 4. Exercise encyclopedia, coaching and visualization
- Expand and review exercise descriptions, original or appropriately licensed animated demonstrations, primary/secondary muscle coverage, technique, breathing, easier/harder options and substitutions.
- Interactive front/back anatomy map with selectable muscle groups, exercise history, planned training and estimated recovery (not a medical measurement).
- Guided sessions with spoken instructions where supported, rep logging, countdown-to-start and rest timers; distinguish these from the count-up assessment stopwatch.
- Interactive date-based charts for assessment comparisons, strength, load, walking, weight, waist, mobility and standing endurance; show only actual recorded data and distinguish unlike exercise variations.
- Nutrition (calories, protein, carbohydrates, fats, fibre), hydration, sleep, fatigue and recovery tracking.

### 5. Optional AI extension
- Keep the assessment and training engine fully functional offline without AI. Establish a clean optional coaching interface; defer model/provider selection and camera-based counting/form feedback until explicitly approved and validated.
- Explore locally processed spoken coaching, explanations and performance summaries. AI must not override deterministic safety/progression rules, invent measurements, diagnose conditions or require upload of private health data. Camera use, if ever implemented, requires explicit opt-in and manual correction.

### 6. Distribution
- Standalone Linux release, tablet/TV layouts and later Android, Windows, macOS and iOS. Verify portability and platform-dependent integrations before claiming support.

General fitness guidance only. Persistent pain or unexplained breathlessness warrants medical assessment. Severe breathlessness, fainting or chest pain warrants emergency care. Progress according to comfort and recovery, not deadlines.
