# DK Health Manager 0.1.0 — scaffold
A 40-plus workout and health app. Application: DK Health Manager. Programme: Operation 50. DK Softworks.

## Run
Extract the archive and double-click `index.html` in a modern browser. No install, dependencies, accounts, or network requests are required. External references are optional links. This is an offline browser-based prototype, not a native packaged executable. Browser storage behavior for file URLs varies; export backups frequently. Do not treat it as a medical record system. Local storage is not encrypted.

## Implemented
- Calendar-based fixed seven-day rotation, no random exercise generator.
- Reawakening phase, very light upper/lower practice and recovery days; 2-day fallback described.
- Guided session steps, one-movement fallback, skip, partial completion, explicit safety readiness setting.
- Eleven original schematic exercise cards (two future movements), text instructions and easier alternatives. Sketches are placeholders, not professionally validated diagrams.
- Walking log with laps, measured loop distance, optional tracker distance and steps, duration, perceived effort. Provisional 0.25 miles is not recorded as fact. Prior unmeasured walks stay unknown.
- Local history, weight and waist tracking, settings and JSON import/export.

## Next milestones
1. Clinically reviewed onboarding and pain-safe modifications; confirm available equipment and baseline; validate anatomy and movement artwork before release.
2. Dedicated phase plans, user-controlled progression, set/repetition/rest timer, exercise-specific load logs and recovery scheduling. Expand full muscle map and deliberate movement coverage; include safe dumbbell equivalents for kettlebell patterns.
3. Walking baseline and trends, pace, optional tracker import; backfill earlier laps only with explicit confirmation.
4. Voice coaching, accessible TV and tablet interface, offline animated diagrams, complete nutrition and recovery education.
5. Native standalone Linux distribution with a real executable, then Windows/macOS as appropriate; durable local database, versioned migrations and tests.

## Guidance
General adult guidelines: CDC https://www.cdc.gov/physical-activity-basics/guidelines/adults.html and NIDDK https://www.niddk.nih.gov/health-information/weight-management/tips-get-active/tips-starting-physical-activity . Start gradually; the initial practice is not an individualized medical prescription. Persistent or unexplained pain or breathlessness warrants medical assessment. Severe breathlessness, fainting or chest pain warrants urgent care.
