# Portfolio Student – Final Complete (Web-ready)

**Author:** Sohel Rahaman — Full‑Stack Developer (MERN/Next.js/Laravel) & Flutter  
**Run:** Only two commands after copying into a fresh Flutter app:
```bash
flutter pub get
flutter run -d chrome   # or windows
```
> Android build works too once SDK path is fixed.

## What’s included
- Single **root Scaffold** with persistent **BottomNav** (animated top indicator perfectly centered per item).
- **Home → Instructions** screen (scrollable).  
- **Portfolio** screen:
  - AppBar like Figma with actions (bell, bag, heart)
  - **TabBar**: Project | Saved | Shared | Achievement
  - Project tab: Search (title filter), scrollable card list (static data)
  - Other tabs: Empty containers (as per assignment)
- **Input** & **Profile** screens: Empty containers (assignment requirement)
- `flutter_screenutil` for responsiveness
- Local assets (SVG placeholders, images), no Google Fonts.

## Copy into a Flutter app
1. Create app & enter:
```bash
flutter create portfolio_student
cd portfolio_student
```
2. Copy everything from this zip into the project root (replace files).
3. Run:
```bash
flutter pub get
flutter run -d chrome
```

## APK (optional)
```bash
flutter build apk --release
```

— Made for Internshala assignment
