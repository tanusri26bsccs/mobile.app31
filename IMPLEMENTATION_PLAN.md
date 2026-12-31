# Implementation Plan — PawCare (Pet Telehealth App)

## Goal
Build a functional, offline-first **Pet Telehealth** mobile app (**PawCare**) on top of the existing Flutter template in `Source-Code/`, keeping the existing project structure and avoiding deleting any existing files.

## Existing Template Analysis
- **Working folder**: `Source-Code/` (Flutter SDK ^3.14.3, `material_ui`, `shared_preferences`)
- **Existing folders**: `core/`, `models/`, `providers/`, `routes/`, `screens/`, `services/`, `theme/`, `utils/`, `widgets/`
- **Legacy template screens preserved**: `dashboard_screen.dart`, `calculator_screen.dart`, `history_screen.dart`, `guide_screen.dart` (kept untouched per user instruction)
- **Git remote**: `origin` → `https://github.com/tanusri26bsccs/mobile.app31.git` (branch: `main`)

## Screens & Bottom Navigation
1. **Home (`home_screen.dart`)** — Greeting, quick triage/emergency banner, upcoming consultation summary, and quick actions.
2. **Vets (`vets_screen.dart`)** — Browse licensed vets, filter by specialty, inspect availability, and book video/chat consultations.
3. **Pets (`pets_screen.dart`)** — Manage pet profiles (name, species, breed, age, weight, notes) stored locally.
4. **Records (`records_screen.dart`)** — View booked consultations, visit notes, and care reminders/checklists.

## Data Model & Persistence (Offline-First)
- `Pet` — `id`, `name`, `species`, `breed`, `age`, `weightKg`, `notes`
- `Vet` — `id`, `name`, `specialty`, `rating`, `experienceYears`, `available`, `fee`
- `Appointment` — `id`, `petId`, `vetId`, `dateTime`, `type` (`Video`/`Chat`), `reason`, `status`
- Local persistence via `shared_preferences` (JSON serialization).

## Theme
- Material 3 light & dark themes (`AppTheme.light`, `AppTheme.dark`)
- Seed color: Veterinary Teal (`#0F766E`), rounded 20dp cards, clean high-contrast typography.

## Milestones
| Milestone | Delivers |
|---|---|
| Setup | Template analysis, `IMPLEMENTATION_PLAN.md`, `PetTelehealthApp` shell & stub screens |
| M1 | Data models (`Pet`, `Vet`, `Appointment`) and `StorageService` (SharedPreferences) |
| M2 | Home dashboard with quick actions, upcoming appointment card, and triage tips |
| M3 | Vets directory with specialty filter & interactive consultation booking flow |
| M4 | Pet profiles CRUD (add, edit, delete pets) persisted locally |
| M5 | Health records & appointments history with status updates & care reminders |
| M6 | Polish, final verification (`flutter analyze`, `flutter test`), release APK/AAB |
