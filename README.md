# Smart Services Food Delivery — M6-A1 Assessment Project

This repository contains the complete implementation for **Module 6 — Local Storage & Offline Database (M6-A1 Assessment)** in Flutter & Dart.

---

## 📱 Project Overview & Structure

The project implements all four practical coding tasks (Section B), the Mini Capstone project (Section C), Section D AI-Augmented Learning demo, and full GitHub CI/CD integration.

```
lib/
├── database/
│   └── database_helper.dart      # SQLite Database Helper (sqflite + sqflite_ffi cross-platform)
├── models/
│   ├── food_item.dart            # Food item data model
│   ├── food_order.dart           # Food order data model
│   └── restaurant.dart           # Restaurant data model
├── screens/
│   ├── capstone_food_bookmarks.dart # Section C Mini Capstone: Offline Bookmarks
│   ├── section_d_ai_demo.dart    # Section D AI Demo Screen with seed check & dialog update
│   ├── task1_restaurant_detail.dart # Task 1: Navigation with route arguments
│   ├── task2_address_form.dart   # Task 2: Delivery address form & validation
│   ├── task3_favourites.dart     # Task 3: Bottom navigation & gesture favourites
│   └── task4_orders.dart         # Task 4: Saved Orders with SQLite persistence
└── main.dart                     # App entrance & Navigation Dashboard
```

---

## 🚀 Tasks & Features Implemented

### 1. Section A — Concept Application Answers
Detailed written answers and reasoning for Questions S1 to S6 are documented in [`ASSESSMENT_ANSWERS.md`](./ASSESSMENT_ANSWERS.md).

### 2. Task 1: Restaurant Detail Navigation
- Displays at least 3 hardcoded restaurant entries on the home screen.
- Navigates to a detail screen passing name, cuisine, and rating via `Navigator.pushNamed` arguments.
- Displays received values in clearly labeled `Text` widgets with a back button.

### 3. Task 2: Delivery Address Form with Validation
- Form screen collecting delivery address (non-empty validation) and 10-digit mobile number (exact 10 numeric digits regex validation).
- Uses `Form` controlled by `GlobalKey<FormState>` and properly disposes `TextEditingController` instances.
- On valid submission, calls `setState` to display a submitted address summary widget below the form without navigating away.

### 4. Task 3: Restaurant Browser with Favourites via Gesture
- `BottomNavigationBar` managing 'Restaurants' and 'Favourites' tabs.
- Displays a `ListView.builder` of restaurant cards on the Restaurants tab.
- Wrapping items in a `GestureDetector`, on `onLongPress` adds/removes items from a favourites list maintained in state.
- Displays an empty state message `"No favourites yet"` on the Favourites tab when empty.

### 5. Task 4: Saved Orders Screen with SQLite Persistence
- 'Place Order' form collecting item name and positive integer quantity with validation.
- Inserts records into SQLite using `sqflite` (`id` auto-increment, `item_name`, `quantity`).
- Navigates via named route to 'My Orders' screen which fetches data on `initState`.
- Swipe-to-dismiss / delete button deletes record from SQLite and updates `setState` immediately.

### 6. Section C: Mini Capstone Project — Offline Food Bookmarks
- `BottomNavigationBar` with 'Browse' and 'Saved' tabs.
- 'Browse' tab displays 6 food items with price and description. Tapping an item navigates via named route to detail view.
- 'Detail' screen provides a 'Bookmark' / 'Remove Bookmark' toggle button inserting/deleting from SQLite with `SnackBar` notifications.
- 'Saved' tab fetches bookmarks from SQLite on screen load with a loading indicator and empty state message `"No bookmarks saved yet"`.

### 7. Section D: AI-Augmented Learning
- Demonstrates SQLite initial launch seed check (`SELECT COUNT(*) FROM orders`), preventing duplicate entries on hot restart.
- Includes dialog for updating record quantity with proper `await` and `setState`.
- Asynchronous delete with immediate UI feedback and rollback resilience.

---

## 🧪 Testing & Code Quality

Run tests locally:
```bash
flutter analyze
flutter test
```

All 6 unit and widget tests pass:
- Restaurant data model verification.
- `FoodOrder` and `FoodItem` SQLite Map serialization/deserialization.
- 10-digit phone number regex validation.
- Positive integer quantity validation.
- Dashboard launch smoke test.

---

## ⚙️ GitHub CI/CD Pipeline

A GitHub Actions workflow is configured in `.github/workflows/flutter_ci.yml` which automatically:
1. Checks out repository code.
2. Configures JDK 17 & Flutter SDK.
3. Installs dependencies (`flutter pub get`).
4. Runs linter analysis (`flutter analyze`).
5. Runs test suite (`flutter test`).
6. Builds release Web application and Android APK.

---

## 💻 Running the App

```bash
# Clone the repository
git clone <your-github-repo-url>
cd untitled

# Get dependencies
flutter pub get

# Run on connected device, emulator, or desktop
flutter run
```
