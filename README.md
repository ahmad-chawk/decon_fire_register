# Decon Passive Fire Penetration Register

Flutter app for quickly filling out the Passive Fire Penetration Register template.

## Project structure

```
lib/
  main.dart                          # App entry point
  theme.dart                         # Colors, typography, shared theme
  models/
    register_model.dart              # RegisterProject + PenetrationEntry data models
  screens/
    project_details_screen.dart      # Step 1 — Site address, job number, date
    penetration_count_screen.dart    # Step 2 — Unit / Floor / Riser / Wall counts
    register_preview_screen.dart     # Step 3 — Preview entries, export to Excel
```

## Getting started

### Prerequisites
- Flutter SDK ≥ 3.0.0
- Dart ≥ 3.0.0

### Setup

```bash
flutter pub get
flutter run
```

### Supported platforms
```bash
flutter run -d chrome          # Web
flutter run -d windows         # Windows desktop
flutter run -d android         # Android
flutter run -d ios             # iOS
```

## Workflow (Phase 1 — current)

1. **Step 1 — Project details**: Enter site address, job number, and date
2. **Step 2 — Penetration counts**: Set how many of each type (Unit / Floor / Riser / Wall)
3. **Step 3 — Preview**: See all generated Photo IDs (U1, U2, F1, F2, R1, R2, W1, W2...) and a summary

### Photo ID naming convention
| Type   | Prefix | Example |
|--------|--------|---------|
| Unit   | U      | U1, U2  |
| Floor  | F      | F1, F2  |
| Riser  | R      | R1, R2  |
| Wall   | W      | W1, W2  |

## Roadmap (upcoming phases)

- **Phase 2**: Fill remaining register fields per entry (location, FRL, fire rating system, etc.)
- **Phase 3**: Export populated entries directly into the Excel template (`Decon__Passive_Fire_Penetration_Register_V1_2.xlsx`)
- **Phase 4**: Save/load drafts, camera integration for photo IDs

## Dependencies

| Package        | Purpose                              |
|---------------|--------------------------------------|
| excel          | Read/write .xlsx files               |
| path_provider  | File system access (desktop/mobile)  |
| file_saver     | Download files on web                |
| intl           | Date formatting                      |
| share_plus     | Share exported files                 |
| google_fonts   | Inter font family                    |
| uuid           | Unique IDs for entries               |
