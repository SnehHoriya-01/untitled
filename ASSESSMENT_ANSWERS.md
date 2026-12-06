# M6-A1 Assessment Responses
**Course:** Flutter / Dart  
**Module:** M6 - Local Storage & Offline Database  
**Assessment Code:** M6-A1  

---

## Section A — Concept Application

### Question S1: Navigation Arguments vs. Fresh Network Call
**Scenario:** Food delivery app navigating from restaurant card on home screen to detail screen showing menu, rating, and estimated delivery time.

#### Answer & Technical Reasoning:
1. **Why Navigation Arguments over Fresh Network Call:**
   - **Zero Latency & Instant Transition:** Restaurant metadata (name, rating, cuisine) is already present in memory on the home screen. Passing it via navigation arguments eliminates loading spinners and delivers an instantaneous screen transition.
   - **Reduced Server Load & Bandwidth Savings:** Avoids redundant HTTP GET requests for data the client already fetched, saving mobile data for users and reducing infrastructure costs.
   - **Offline Availability:** Navigation arguments allow the detail screen to render even if the user temporarily loses internet connectivity after loading the home screen.

2. **Flutter Approach:**
   - Use Flutter's route argument system via `Navigator.pushNamed`:
     ```dart
     Navigator.pushNamed(
       context,
       '/detail',
       arguments: {
         'name': restaurant.name,
         'rating': restaurant.rating,
       },
     );
     ```
   - In the target detail screen, extract the arguments inside `build()`:
     ```dart
     final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
     ```

3. **Trade-Off for Large Datasets:**
   - **Memory & Stale Data Trade-off:** Passing very large data structures (e.g., hundreds of nested menu items, reviews, and high-res image URLs) increases memory allocation across navigation history and risks displaying **stale data** if prices or stock change on the backend while the user navigates.
   - **Best Practice Solution:** Pass only the lightweight entity identifier (`restaurantId`) via arguments, render cached header details immediately, and lazily fetch heavy sub-resources (like full itemized menus) on demand.

---

### Question S2: Form Widget with GlobalKey vs. Manual Validation in setState
**Scenario:** Checkout screen collecting delivery address and a 10-digit phone number.

#### Answer & Technical Reasoning:
1. **Comparison:**
   - **Form + GlobalKey Approach:** Declarative and framework-managed. Uses `Form(key: _formKey)` and `TextFormField` widgets with custom `validator` callbacks. Validation is executed atomically via `_formKey.currentState!.validate()`.
   - **Manual `setState` Approach:** Imperative. Developer manually listens to text changes, maintains boolean flags or error message strings in state for each field, and calls `setState()` to update error text under inputs.

2. **Advantage of Form Widget Approach in Checkout:**
   - **Atomic Batch Validation & Inline UX:** A single call to `_formKey.currentState!.validate()` validates all form fields simultaneously, highlights invalid fields in red, and renders inline error text directly below the respective inputs without writing custom state variables for each field.
   - **Form Lifecycle Management:** Provides built-in methods like `.save()` and `.reset()`, and handles focus traversal automatically across inputs.

3. **When Manual Validation Might Be Preferred:**
   - Single-field lightweight inputs (e.g., a simple search bar or promo code input) where setting up a `Form` and `GlobalKey` adds unnecessary boilerplate.
   - Asynchronous validation flows where validation depends on external API responses (e.g., real-time username availability checks) rather than synchronous regex rules.

---

### Question S3: GridView.builder vs. ListView.builder & Performance Impact
**Scenario:** Restaurants displayed as a 2-column grid on Home tab and single-column list on Search results.

#### Answer & Technical Reasoning:
1. **Justification:**
   - **GridView.builder on Home Tab:** Fits visual browsing guidelines by displaying items side-by-side using `SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2)`.
   - **ListView.builder on Search Results:** Fits text-dense search result displays where horizontal space is needed for detailed text snippets (cuisine, distance, address).

2. **Property Roles:**
   - **`crossAxisCount`:** Specifies the exact number of grid columns along the cross-axis (horizontal axis in vertical scrolling).
   - **`itemExtent`:** Forces fixed item height in `ListView`, enabling Flutter's layout engine to skip layout measurement for off-screen items, greatly optimizing scroll performance.

3. **Impact of using `Column` for 200 items:**
   - `Column` instantiates **all 200 items immediately** in memory upon build, ignoring viewport boundaries. This leads to heavy frame drops (UI jank), excessive RAM consumption, potential Out-Of-Memory (OOM) crashes, and throws an `Unbounded Height / RenderFlex Overflow` exception unless wrapped in a constrained scroll view. `ListView.builder` / `GridView.builder` lazily build items only as they scroll into view.

---

### Question S4: Navigation State Management & Deep-Linking Issues
**Scenario:** BottomNavigationBar managing Home, Search, Orders, Profile sections. Long-press adds items to Favourites.

#### Answer & Technical Reasoning:
1. **Parent `setState` vs. `Provider`:**
   - **Parent `setState`:** Tightly couples tab navigation state to the top-level Scaffold. Changing tabs triggers a full rebuild of the parent widget tree and requires prop drilling callbacks to child widgets.
   - **`Provider` (e.g., `ChangeNotifierProvider`):** Decouples state from the UI tree. Any widget at any depth can read/update `selectedIndex` without prop drilling or unnecessary ancestor rebuilds.

2. **Deep-Linking Problem with `setState` alone:**
   - When a push notification deep-links a user directly into the `Orders` tab (index 2), a `setState`-based parent widget defaults to `selectedIndex = 0` on initialization unless complex routing arguments are drilled down.
   - If a deep action occurs in a child widget, calling `setState` at the child level cannot update the parent's `BottomNavigationBar` index, causing UI desynchronization where the displayed screen does not match the highlighted bottom navigation tab.

---

### Question S5: SharedPreferences vs. SQLite Structural Differences
**Scenario:** Persisting last selected delivery address vs. full order history (items, quantities, timestamps).

#### Answer & Technical Reasoning:
1. **Why SharedPreferences is suitable for address but NOT order history:**
   - **SharedPreferences** is a key-value store intended for simple scalar preferences (strings, booleans, integers). Storing a single delivery address string (`key: "last_address"`) fits this key-value model perfectly.

2. **Structural Limitation of SharedPreferences:**
   - SharedPreferences lacks relational table structures, data types, indexing, and SQL querying (`WHERE`, `ORDER BY`). Storing order history in SharedPreferences requires serializing the entire list into a monolithic JSON string. As order history grows, reading/writing and parsing the whole JSON string on every update causes high disk I/O, potential data loss, and poor performance.

3. **What SQLite Offers:**
   - **Relational Tables & Schema Enforcement:** Supports structured columns (`id`, `item_name`, `quantity`, `created_at`).
   - **ACID Transactions & SQL Querying:** Enables efficient indexing, filtered querying (`SELECT * FROM orders WHERE quantity > 1`), atomic writes, and partial updates without rewriting the entire database.

---

### Question S6: Asynchronous Sequence of SQLite Delete Operation & Error Resilience
**Scenario:** Deleting a record from SQLite database and refreshing the list on screen immediately.

#### Answer & Technical Reasoning:
1. **Asynchronous Sequence Walkthrough:**
   - **Step 1 (Optimistic UI Update):** Remove the item from the in-memory Dart list inside `setState()` immediately. This provides instant feedback to the user without waiting for disk I/O. Keep a temporary copy of the deleted record and its index.
   - **Step 2 (Async Database Call):** Await the asynchronous database execution:
     ```dart
     await DatabaseHelper.instance.deleteOrder(order.id);
     ```
   - **Step 3 (Exception Handling & Rollback):** Wrap the database call inside a `try-catch` block:
     ```dart
     try {
       await DatabaseHelper.instance.deleteOrder(order.id);
     } catch (e) {
       // Revert UI state on database failure
       setState(() {
         orders.insert(originalIndex, deletedOrder);
       });
       ScaffoldMessenger.of(context).showSnackBar(
         SnackBar(content: Text('Failed to delete order: $e')),
       );
     }
     ```

---

## Section D — AI-Augmented Learning

### Step 1 · Build with AI Prompt
**Prompt Given:**
> *"Write a Flutter application using sqflite that stores food order records in a SQLite table with columns id (auto-increment INTEGER), item_name (TEXT), and quantity (INTEGER). Seed 3 sample records on startup, display them in a ListView, allow updating item quantity via a dialog, and allow deleting records with instant list refresh."*

---

### Step 2 · AI Original Code vs. Corrected Code

#### ❌ AI's Original Flawed Code Snippet:
```dart
// AI Flawed Database Seeding (Runs on EVERY hot restart / app launch)
void initDb() async {
  database = await openDatabase('orders.db', version: 1, onCreate: (db, v) {
    db.execute('CREATE TABLE orders (id INTEGER PRIMARY KEY AUTOINCREMENT, item_name TEXT, quantity INTEGER)');
  });
  // BUG 1: Inserts duplicates on every restart because table existence is not checked
  await database.insert('orders', {'item_name': 'Pizza', 'quantity': 2});
  await database.insert('orders', {'item_name': 'Burger', 'quantity': 1});
  await database.insert('orders', {'item_name': 'Soda', 'quantity': 3});
}

// AI Flawed Delete Function
void deleteOrder(int id) {
  // BUG 2: Missing await on asynchronous database call
  database.delete('orders', where: 'id = ?', whereArgs: [id]);
  // BUG 3: Does not call setState or reload data, UI stays unchanged until manual reload
}
```

---

#### ✅ Corrected Implementation:
```dart
// Corrected Seeding Logic (Checks if table is empty first)
Future<void> seedInitialOrdersIfEmpty() async {
  final db = await instance.database;
  final count = Sqflite.firstIntValue(
    await db.rawQuery('SELECT COUNT(*) FROM orders'),
  );
  if (count == 0) {
    await insertOrder(const FoodOrder(itemName: 'Margherita Pizza', quantity: 2));
    await insertOrder(const FoodOrder(itemName: 'Cheeseburger Combo', quantity: 1));
    await insertOrder(const FoodOrder(itemName: 'Iced Matcha Latte', quantity: 3));
  }
}

// Corrected Delete Operation with Async/Await & Immediate setState Refresh
Future<void> deleteOrder(int orderId, int index) async {
  final deletedOrder = _orders[index];
  
  // 1. Instant UI update
  setState(() {
    _orders.removeAt(index);
  });

  try {
    // 2. Await asynchronous SQLite deletion
    await DatabaseHelper.instance.deleteOrder(orderId);
  } catch (e) {
    // 3. Rollback UI if database operation fails
    setState(() {
      _orders.insert(index, deletedOrder);
    });
  }
}
```

---

### Step 3 · Correction Summary Note (3–4 Lines)
> **Summary Note:**  
> The AI code suffered from three major issues: it inserted duplicate sample records on every hot restart due to a missing table count check, omitted the required `await` keyword on asynchronous `database.delete()` calls, and failed to call `setState()` after database modifications. My corrected version adds an `isTableEmpty` check prior to seeding, properly awaits database promises, and performs an optimistic `setState()` update with automatic error rollback if database deletion fails.
