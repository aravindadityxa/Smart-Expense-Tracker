# 💎 Smart Expense Tracker

A **premium-quality Flutter mobile application** for expense tracking with stunning UI, smooth animations, and complete analytics.

![Platform](https://img.shields.io/badge/Platform-Flutter-blue)
![Languages](https://img.shields.io/badge/Languages-Dart-darkgreen)
![License](https://img.shields.io/badge/License-MIT-green)

---

## 🎯 Features

✨ **Beautiful UI**
- Fintech-quality design (Google Pay / PhonePe level)
- Dark mode support
- Smooth animations and transitions
- Premium gradient cards
- Soft shadows and rounded corners

📊 **Comprehensive Expense Tracking**
- Add / delete expenses
- 7 expense categories (Food, Transport, Shopping, Entertainment, Bills, Health, Other)
- Real-time total calculation
- Filter by date and category
- Search functionality

📈 **Analytics Dashboard**
- Pie charts for spending breakdown
- Category-wise analysis
- Average transaction tracking
- Visual statistics

💾 **Local Storage**
- All data saved locally using SharedPreferences
- No internet required
- Fast and secure

🎨 **Premium UI Elements**
- Poppins font family
- 8pt spacing system
- Custom widgets
- Page transitions
- List animations with swipe-to-delete

---

## 🏗️ Project Architecture

```
lib/
├── core/
│   ├── theme/
│   │   └── app_theme.dart      # Theme configuration (light & dark)
│   └── utils/
│       └── constants.dart       # Spacing, colors, shadows
├── models/
│   └── expense.dart            # Expense data model
├── providers/
│   └── expense_provider.dart   # State management (Provider)
├── services/
│   └── storage_service.dart    # Local storage with SharedPreferences
├── screens/
│   ├── dashboard_screen.dart   # Home screen with summary
│   ├── expense_list_screen.dart # All expenses with filters
│   └── analytics_screen.dart   # Charts & statistics
├── widgets/
│   ├── custom_widgets.dart     # Reusable UI components
│   ├── expense_card.dart       # Expense list card with swipe delete
│   └── add_expense_bottom_sheet.dart # Add expense form
└── main.dart                   # App entry point
```

---

## 📦 Dependencies

- **provider**: ^6.0.0 - State management
- **shared_preferences**: ^2.2.2 - Local storage
- **fl_chart**: ^0.64.0 - Beautiful charts
- **google_fonts**: ^6.1.0 - Premium fonts
- **intl**: ^0.19.0 - Date/time formatting
- **uuid**: ^4.0.0 - Unique ID generation

---

## 🚀 Getting Started

### Step 1: Install Flutter

#### **Windows:**
1. Download Flutter from https://flutter.dev/docs/get-started/install/windows
2. Extract to a location (e.g., `C:\flutter`)
3. Add Flutter to PATH:
   - Open Environment Variables (Win + R → `sysdm.cpl` → Advanced → Environment Variables)
   - Add `C:\flutter\bin` to PATH
4. Verify installation:
   ```powershell
   flutter --version
   flutter doctor
   ```

#### **macOS:**
```bash
brew install flutter
```

#### **Linux:**
```bash
git clone https://github.com/flutter/flutter.git -b stable
export PATH="$PATH:`pwd`/flutter/bin"
```

### Step 2: Create Flutter Project

**Option A: Copy pre-created files (RECOMMENDED FOR THIS PROJECT)**
1. Navigate to where you want the project
2. Create a Flutter project:
   ```bash
   flutter create smart_expense_tracker
   cd smart_expense_tracker
   ```

3. Replace the following files/folders:
   - Delete `lib/main.dart`
   - Copy all files from this project's `lib/` folder into your project's `lib/` folder
   - Copy `pubspec.yaml` from this project to your project (replace)
   - Copy `analysis_options.yaml` if you want linting

**Option B: Start fresh**
```bash
flutter create smart_expense_tracker
cd smart_expense_tracker
```

### Step 3: Install Dependencies

```bash
flutter pub get
```

Or if using VS Code:
- Press `Ctrl+Shift+P`
- Type "Flutter: Get Packages"
- Press Enter

### Step 4: Run the App

#### **On Android Emulator:**
```bash
# Start emulator first
emulator -avd <emulator_name>

# Then run app
flutter run
```

#### **On iOS Simulator (macOS only):**
```bash
open -a Simulator
flutter run
```

#### **On Physical Device:**
1. Connect your phone via USB
2. Enable Developer Mode (Settings → About → Tap Build Number 7 times)
3. Enable USB Debugging
4. Run:
   ```bash
   flutter devices  # List connected devices
   flutter run
   ```

#### **In VS Code:**
1. Open the project in VS Code
2. Press `F5` or go to Run → Start Debugging
3. Select your device

---

## 📂 File Placement Guide

```
your_project/
├── lib/
│   ├── core/
│   │   ├── theme/
│   │   │   └── app_theme.dart
│   │   └── utils/
│   │       └── constants.dart
│   ├── models/
│   │   └── expense.dart
│   ├── providers/
│   │   └── expense_provider.dart
│   ├── services/
│   │   └── storage_service.dart
│   ├── screens/
│   │   ├── dashboard_screen.dart
│   │   ├── expense_list_screen.dart
│   │   └── analytics_screen.dart
│   ├── widgets/
│   │   ├── custom_widgets.dart
│   │   ├── expense_card.dart
│   │   └── add_expense_bottom_sheet.dart
│   └── main.dart
├── pubspec.yaml
├── analysis_options.yaml
└── README.md
```

---

## 🎮 How to Use the App

### Dashboard Screen
- **View total expenses** and today's spending
- **Quick actions** to navigate to all expenses or analytics
- **Recent expenses** list with swipe-to-delete
- **FAB button** to add new expense

### Add Expense
1. Press the floating action button (+ icon)
2. Fill in:
   - Description (required)
   - Amount (required, numeric)
   - Category (7 options)
   - Date (defaults to today)
   - Notes (optional)
3. Click "Add Expense"

### All Expenses Screen
- **Search** by description
- **Filter** by category
- **View** all expenses sorted by date
- **Delete** by swiping right
- **See total** for filtered expenses

### Analytics Screen
- **Pie chart** showing spending distribution
- **Category breakdown** with percentages
- **Statistics**: Total expenses, average transaction, count
- **Visual progress bars** for each category

---

## 🎨 Customization

### Change Primary Color
Edit `lib/core/theme/app_theme.dart`:
```dart
static const Color primaryLight = Color(0xFF6366F1); // Change this
```

### Modify Spacing
Edit `lib/core/utils/constants.dart`:
```dart
class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  // ...
}
```

### Add New Category
Edit `lib/models/expense.dart`:
```dart
enum ExpenseCategory {
  food('🍔 Food'),
  transport('🚗 Transport'),
  newCategory('🎯 New Category'), // Add here
}
```

Then update `_getCategoryColor()` methods in screens.

---

## 🐛 Troubleshooting

### ❌ "flutter command not found"
**Solution:**
1. Add Flutter to PATH (see Installation step)
2. Restart terminal/VS Code

### ❌ "No Android emulator available"
**Solution:**
1. Open Android Studio
2. Tools → Device Manager
3. Create a new virtual device
4. Launch emulator

### ❌ "Missing dependencies error"
**Solution:**
```bash
flutter clean
flutter pub get
flutter run
```

### ❌ "Cannot find SharedPreferences"
**Solution:**
```bash
flutter pub cache clean
flutter pub get
```

### ❌ "Build failed on iOS"
**Solution:**
```bash
cd ios
rm -rf Pods
cd ..
flutter clean
flutter pub get
flutter run
```

### ❌ App is slow or crashes
**Solution:**
1. Run in release mode:
   ```bash
   flutter run --release
   ```
2. Clear app data and reinstall

---

## 🚀 Build for Release

### Android APK
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

### Android App Bundle
```bash
flutter build appbundle --release
# Output: build/app/outputs/bundle/release/app-release.aab
```

### iOS IPA
```bash
flutter build ipa --release
# Output: build/ios/ipa/
```

---

## 📊 Code Quality

The project includes:
- ✅ Flutter linting rules (`analysis_options.yaml`)
- ✅ Clean architecture with separation of concerns
- ✅ Reusable widgets and components
- ✅ Proper state management with Provider
- ✅ Type-safe code with proper null safety
- ✅ Comprehensive comments

---

## 💡 Tips & Best Practices

1. **Always use `flutter pub get`** after changes to pubspec.yaml
2. **Hot reload** during development: Press `R` in terminal
3. **Hot restart** for major changes: Press `Shift+R`
4. **Use Flutter DevTools**: `flutter pub global activate devtools` then `devtools`
5. **Check performance** with Performance Overlay: Press `P` during app run

---

## 📝 License

This project is open source and available under the MIT License.

---

## 🎓 Learning Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Provider Package](https://pub.dev/packages/provider)
- [Flutter Material Design](https://material.io)
- [Dart Language](https://dart.dev)

---

## 📞 Support

If you get any error, please:

1. **Check the error message** carefully
2. **Run:**
   ```bash
   flutter doctor -v
   ```
3. **Try:**
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```
4. **Share the error** with:
   - Flutter version (`flutter --version`)
   - Device info (`flutter devices`)
   - Complete error message

---

## ✨ Features in Detail

### 🎨 Premium UI
- Gradient cards with soft shadows
- Custom rounded borders (16pt+ radius)
- Smooth page transitions
- Loading and empty states
- Dark mode support

### 🧮 Expense Management
- Add expenses with 7 categories
- Delete with slide gesture
- Filter by date and category
- Search functionality
- Real-time calculations

### 📊 Analytics
- Pie chart visualization
- Category breakdown
- Statistics dashboard
- Percentage calculations
- Progress indicators

### 💾 Data Persistence
- Local storage with SharedPreferences
- Automatic save on every action
- Data persistence across sessions
- No cloud dependency

---

## 🎉 Congratulations!

You now have a **production-quality expense tracker app**! 

**Next Steps:**
- Customize colors and branding
- Add more categories
- Implement budget limits
- Add export to PDF
- Share expenses feature

**Happy Coding! 🚀**
