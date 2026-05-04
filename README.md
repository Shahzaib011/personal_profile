# Personal Profile Card App 🪪

A professional Flutter profile card app with modern UI, smooth animations, and clean design.

---

## ✨ Features

- 🎨 **Modern card design** with gradient header, shadows & rounded corners
- 🧑 **Circular avatar** loaded from network (DiceBear API)
- 🟢 **Online indicator** badge on avatar
- 🏷️ **Skill chips** with color-coded tags
- 📞 **Tap-to-call** phone integration
- 📧 **Tap-to-email** mail integration
- 🎞️ **Fade + slide animation** on card entrance
- 🔤 **DM Sans font** via Google Fonts

---

## 📁 Project Structure

```
personal_profile_card_app/
├── lib/
│   └── main.dart          # All widgets in one clean file
├── analysis_options.yaml
├── pubspec.yaml
└── README.md
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK **3.x or later** installed
- Internet connection (avatar image + Google Fonts are fetched from network)

### Steps

```bash
# 1. Navigate into the project folder
cd personal_profile_card_app

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run
```

> ✅ No assets folder needed — the avatar is loaded from a URL.

---

## 📦 Dependencies

| Package | Version | Purpose |
|---|---|---|
| `google_fonts` | ^6.2.1 | DM Sans typeface |
| `url_launcher` | ^6.3.0 | Tap-to-call / tap-to-email |

---

## 📱 Widgets Used

- `Scaffold` — page scaffold
- `AppBar` — top navigation bar
- `Column` — vertical layout
- `Card` — profile card container
- `CircleAvatar` — rounded profile picture
- `Text` — name, profession, contact info
- `Icon` — phone & email icons
- `SizedBox` — spacing

---

## 🎨 Customisation

Edit the `ProfileData` constant inside `_ProfileCardScreenState` to update:
- Name, profession, tagline
- Phone number and email
- Avatar URL (replace with your own or a local `AssetImage`)
- Skill tags and their colors

---

## 📸 Screenshots

Run the app on a simulator or device to see the profile card with a smooth entrance animation!
