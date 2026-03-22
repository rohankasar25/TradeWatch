# TradeWatch – Flutter Trading Watchlist App

A clean and scalable Flutter application that replicates a stock trading watchlist with real-time updates, sorting, searching, and reordering functionality using the BLoC architecture.

---

## ✨ Features

* 📊 Real-time Market Indices (simulated)
* 🔍 Search stocks
* 🔃 Drag & Drop Reordering (Save to apply)
* 🗑 Delete stocks
* 🔽 Sorting options
* 🎯 Clean & responsive UI

---

## 🏗 Architecture

The app follows a **modular BLoC architecture** for scalability and maintainability.

### 📁 Project Structure

```
lib/
 ├── modules/
 │    └── watch_list/
 │         ├── bloc/
 │         │    ├── watch_list_bloc.dart
 │         │    ├── watch_list_event.dart
 │         │    └── watch_list_state.dart
 │         │
 │         ├── model/
 │         │    ├── market_index.dart
 │         │    └── stock.dart
 │         │
 │         └── screens/
 │              ├── edit_watch_list_screen.dart
 │              └── watch_list_screen.dart
 │
 └── main.dart
```

---

## 🔁 State Management

* Built using `flutter_bloc`
* Business logic handled inside BLoC
* UI remains reactive and clean

---

## ⚙️ Key Implementation Details

### 🔄 Reordering

* Implemented using `ReorderableListView`
* Changes stored locally and applied on Save

### 🔍 Search

* Real-time filtering via BLoC
* Maintains original + filtered list

### 🔽 Sorting

* Enum-based sorting logic
* Centralized inside BLoC

### 📈 Live Updates

* Simulated using `Timer.periodic`
* Randomized price updates

---

## 🚀 Getting Started

```bash
flutter pub get
flutter run
```

---

## 📦 Dependencies

* flutter_bloc
* equatable

---

## 🎯 Design Decisions

* Modular folder structure (`modules/`)
* Separation of concerns using BLoC
* Focus on UX and performance

---

## 📌 Notes

* Uses dummy data (no backend)
* Designed to simulate real trading UI

---

## 🎥 Demo Video

[Click here to watch the demo](https://drive.google.com/file/d/1G-zhFzYvrYIyguxjHXtj_z8QHSV8LDrw/view?usp=drive_link)

## 👨‍💻 Author

Rohan

---

## 🙌 Thank You

Thank you for reviewing this assignment. Looking forward to your feedback!
