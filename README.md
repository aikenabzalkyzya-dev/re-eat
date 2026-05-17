# RE-EAT — Food Rescue Platform (100% MVP)

Flutter app for rescuing surplus food from restaurants, bakeries, and cafés — inspired by Too Good To Go, with premium startup UI.

## Run

```bash
cd re_eat
flutter pub get
flutter run
```

**Demo login:** `alex@reeat.app` / `password`

---

## Feature checklist (100%)

### Onboarding & auth
- [x] Animated splash + eco particles
- [x] 3 onboarding screens with **Lottie**
- [x] Login / Register + validation
- [x] Social login UI + forgot password dialog
- [x] Terms & Privacy screens

### Discovery
- [x] Home: search, categories, filters & sort
- [x] Featured carousel + promo banner
- [x] Map preview + explore partners
- [x] Shimmer loading + pull-to-refresh
- [x] 12 food offers + 12 restaurant profiles

### Food & restaurants
- [x] Food details (hero, reviews, share, favorites)
- [x] **Restaurant detail** page with all offers
- [x] Sticky bottom **Reserve** bar (no fullscreen bug)

### Cart & checkout
- [x] Cart with qty controls
- [x] **Checkout** (card UI, promo REEAT10)
- [x] **Confetti** + Lottie success
- [x] **QR pickup code** on success & orders

### Orders
- [x] Active / completed tabs
- [x] Order detail + countdown + cancel
- [x] Mark picked up

### Profile & business
- [x] Profile stats + edit
- [x] Favorites, notifications (swipe dismiss)
- [x] Settings + **dark mode**
- [x] Business dashboard (line + **pie chart**)
- [x] Add / edit / delete listings

### Tech
- [x] Provider state + SharedPreferences
- [x] Clean architecture (`core`, `models`, `providers`, `screens`, `widgets`, `services`, `utils`)
- [x] google_fonts, flutter_animate, lottie, cached_network_image, fl_chart, confetti, qr_flutter
- [x] Widget tests
- [x] Android green splash + INTERNET permission

---

## Demo script (3 min)

1. Splash → Onboarding → Login  
2. Home → filter by discount → open offer → **Reserve**  
3. Floating cart → Checkout → Pay → **Confetti + QR**  
4. Orders → detail → countdown → pick up  
5. Profile → Business → add listing  
6. Settings → dark mode  

---

## Project structure

```
lib/
├── core/           theme, routes, transitions, app.dart
├── models/
├── providers/      AppProvider, ThemeProvider
├── services/       dummy_data, storage_service
├── screens/        20+ screens
├── widgets/        reusable UI
└── utils/
assets/lottie/      animations
```

## Tests

```bash
flutter test
flutter analyze
```

---

**RE-EAT** — Rescue food. Save money. Save the planet. 🌿
