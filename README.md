# Director

Business visibility app for small businesses in Kenya. Flutter client (Windows first, Android next) and a Rust/Axum/Postgres backend (added in a later slice).

- `app/`: Flutter client
- `docs/`: architecture proposal and the original build prompt
- `design/`: HTML reference designs (open `design/index.html`)
- `backend/`: Rust backend (not started)

## Run the app (Windows)

Requires Flutter stable with Windows desktop enabled and Visual Studio 2022 with the "Desktop development with C++" workload.

```powershell
cd app
flutter create --platforms=windows --project-name director .
flutter pub get
flutter analyze
flutter test
flutter run -d windows
```

`flutter create .` adds the `windows/` runner next to the existing `lib/`, `pubspec.yaml` and `assets/`. If it asks to overwrite anything, say no. Commit the generated `windows/` folder.

## Status

Slice 1a: design tokens (dark and light), app shell, sidebar, top bar, Today screen with demo data, and placeholders for the other eight pages.

Fonts: Inter (SIL Open Font License, see `app/assets/fonts/Inter-LICENSE.txt`).
