
 Tasneem's Boutique 👗👜👠

A complete Flutter fashion e-commerce mobile application built with a clean three-layer architecture, SQLite persistence, and per-user data isolation.

> Developed for CEN306 – Mobile Application Design and Development
> Student: Tasneem Al-Bdewi
> 

Video App 🎬📱
https://github.com/user-attachments/assets/a3bab5b1-82c6-4b43-aae2-2c88cf40e7c5

 📱 Overview

Tasneem's Boutique allows users to register an account, browse fashion products by category, manage a personal shopping cart, complete checkout with multiple payment options, and track their order history — all stored locally using SQLite.

---

 ✨ Features

- **User Authentication** — Register, login, logout with SQLite-based credential storage
- **Product Browsing** — Browse Clothes, Bags, and Shoes by category
- **Product Details** — View images, prices, and select sizes (XS–XL for clothes, 36–41 for shoes)
- **Per-User Shopping Cart** — Add, remove, and adjust quantities; isolated by user
- **Checkout** — Delivery info + Credit Card or Cash on Delivery payment
- **Order History** — View past orders with status (Processing / Delivered / Cancelled)
- **Dark Mode** — Instant app-wide theme toggle
- **Notifications** — In-app notification center with read/unread states
- **Settings** — Notification preferences, dark mode, app info

---

🏗️ Architecture

The app follows a strict **three-layer architecture**:

```
UI Layer (screens/, widgets/)
        ↓
Logic Layer (logic_layer/providers/)
        ↓
Repository Layer (data_layer/repositories/)
        ↓
DAO Layer (data_layer/dao/)
        ↓
Data Layer (data_layer/database/, data_layer/models/)
```

| Layer | Responsibility |
|---|---|
| **UI** | Screens and widgets; displays data, handles input, navigates via named routes |
| **Logic** | `ChangeNotifier` Providers manage state, validate input, call Repositories |
| **Repository** | Abstracts data source from business logic; applies business rules |
| **DAO** | Executes all SQL operations (INSERT/SELECT/UPDATE/DELETE) |
| **Data** | SQLite database (`db_helper.dart`) and model classes |

---

 📂 Project Structure

```
lib/
├── main.dart                     # MultiProvider + theme switching
├── core/
│   ├── constants.dart            # Route names, category keys
│   ├── theme.dart                # Colors, text styles, themes (no hardcoded colors)
│   └── router.dart                # Named route generation
├── data_layer/
│   ├── database/
│   │   └── db_helper.dart        # SQLite init, 4 tables, versioning
│   ├── models/
│   │   ├── product.dart
│   │   ├── cart_item.dart
│   │   ├── user.dart
│   │   └── order.dart
│   ├── dao/
│   │   ├── product_dao.dart
│   │   ├── cart_dao.dart
│   │   ├── user_dao.dart
│   │   └── order_dao.dart
│   └── repositories/
│       ├── product_repository.dart
│       ├── cart_repository.dart
│       ├── user_repository.dart
│       └── order_repository.dart
├── logic_layer/
│   └── providers/
│       ├── product_provider.dart
│       ├── cart_provider.dart
│       ├── auth_provider.dart
│       └── order_provider.dart
├── screens/                      # 14 screens
└── widgets/
    ├── category_card.dart
    └── product_card.dart
```

---

🗄️ Database Schema (SQLite)

| Table | Key Columns |
|---|---|
| `users` | id, name, email (unique), password |
| `products` | id, name, price, image, category |
| `cart` | id, userId, productId, name, price, image, size, quantity |
| `orders` | id, userId, items, total, address, paymentMethod, status, date |

Each user's `cart` and `orders` are isolated via the `userId` foreign key, ensuring users only see their own data.

---

 🛠️ Tech Stack

| Tool | Purpose |
|---|---|
| **Flutter / Dart** | Cross-platform UI framework |
| **sqflite** | Local SQLite database |
| **provider** | State management (ChangeNotifier) |
| **path** | Database file path resolution |
| **flutter_launcher_icons** | App icon generation |

---
 🚀 Getting Started

 Prerequisites
- Flutter SDK installed
- Android Studio / VS Code with Flutter plugin
- An Android emulator or physical device

 Installation

```bash
# Clone the repository
git clone <repository-url>
cd boutique

# Install dependencies
flutter pub get

# Run the app
flutter run
```

 Generate App Icon (if needed)

```bash
dart run flutter_launcher_icons
```

---

 🧪 Testing

The app was manually tested on an Android emulator covering:
- Registration and login validation
- Per-user cart and order isolation
- Add to cart, quantity updates, checkout flow
- Order persistence across app restarts
- Dark Mode toggle

---

 📌 Notes

- All data is stored **locally** on the device; no cloud sync.
- Passwords are stored as plain text in this version (educational project scope).
- Notifications use static mock data.

---

 👩‍💻 Author

Tasneem Al-Bdewi
