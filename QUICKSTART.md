# 🚀 Quick Start Guide

## Getting Started in 5 Minutes

### Step 1: Install Flutter
If you haven't installed Flutter yet:
1. Visit https://flutter.dev/docs/get-started/install
2. Download Flutter SDK for your operating system
3. Add Flutter to your PATH
4. Run `flutter doctor` to verify installation

### Step 2: Set Up Your IDE
**Option A: VS Code**
1. Install VS Code
2. Install Flutter extension
3. Install Dart extension

**Option B: Android Studio**
1. Install Android Studio
2. Install Flutter plugin
3. Install Dart plugin

### Step 3: Create Project
```bash
# Create a new Flutter project
flutter create hotel_management_system

# Navigate to the project
cd hotel_management_system
```

### Step 4: Replace Files
1. Copy all the provided files into your project:
   - Replace `lib/main.dart` with the provided main.dart
   - Create folders: `lib/models/`, `lib/screens/`, `lib/services/`, `lib/widgets/`
   - Copy all model files to `lib/models/`
   - Copy all screen files to `lib/screens/`
   - Copy database_service.dart to `lib/services/`
   - Copy stat_card.dart to `lib/widgets/`
   - Replace `pubspec.yaml` with the provided one

### Step 5: Install Dependencies
```bash
flutter pub get
```

### Step 6: Run the App
```bash
# For Android
flutter run

# For specific device
flutter devices  # List available devices
flutter run -d <device-id>

# For web
flutter run -d chrome

# For desktop (Windows)
flutter run -d windows

# For desktop (macOS)
flutter run -d macos

# For desktop (Linux)
flutter run -d linux
```

## 📱 First Launch

When you first run the app:
1. The database will be automatically created
2. Sample rooms will be added (7 rooms with different types)
3. You'll see the Dashboard with statistics
4. All stats will show zeros initially (no guests or bookings yet)

## 🎯 Try These Actions

### Add Your First Guest
1. Click on **Guests** in the sidebar
2. Click **Add Guest** button
3. Fill in: Name (required), Contact (required)
4. Optional: Email, ID Proof, Address
5. Click **Save**

### Add a Custom Room
1. Click on **Rooms** in the sidebar
2. Click **Add Room** button
3. Enter room number (e.g., "501")
4. Select room type
5. Enter price per night
6. Add description
7. Click **Save**

### View Reports
1. Click on **Reports** in the sidebar
2. See your revenue statistics
3. View room type analysis

## 🔧 Troubleshooting

### Issue: "Package not found"
```bash
flutter clean
flutter pub get
```

### Issue: "Build failed"
```bash
flutter doctor
# Fix any issues shown
flutter clean
flutter pub get
flutter run
```

### Issue: "Database error"
- Uninstall the app completely
- Run `flutter clean`
- Reinstall: `flutter run`

### Issue: "UI not displaying correctly"
- Make sure you're using Flutter 3.0+
- Check that all dependencies installed: `flutter pub get`
- Try hot restart: Press 'R' in terminal

## 💡 Tips

- **Hot Reload**: Press 'r' in terminal while app is running
- **Hot Restart**: Press 'R' in terminal (capital R)
- **Debug**: Use Flutter DevTools for debugging
- **Refresh Data**: Use the refresh icon in each screen's app bar

## 📚 Learn More

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Material Design 3](https://m3.material.io/)
- [Sqflite Package](https://pub.dev/packages/sqflite)

## 🎨 Customization

### Change Colors
Edit colors in `main.dart`:
```dart
colorScheme: ColorScheme.fromSeed(
  seedColor: const Color(0xFF2C3E50), // Change this!
  brightness: Brightness.light,
),
```

### Change App Name
Edit in `pubspec.yaml`:
```yaml
name: your_custom_name
```

### Add App Icon
1. Add icon image to `assets/icon.png`
2. Update `pubspec.yaml`
3. Run `flutter pub run flutter_launcher_icons:main`

## ✅ Checklist

- [ ] Flutter SDK installed and in PATH
- [ ] IDE set up with Flutter/Dart plugins
- [ ] All files copied to correct locations
- [ ] Dependencies installed (`flutter pub get`)
- [ ] App runs successfully
- [ ] Sample rooms visible in Rooms screen
- [ ] Can add a test guest
- [ ] Can navigate between all screens

## 🎉 Success!

If you can see the Dashboard with the beautiful gradient cards, you're all set!

Now explore the app and customize it to your needs.

---

**Need Help?** Check the main README.md for detailed documentation.

## 🧪 About Testing

The default `test/widget_test.dart` file has been updated to work with this project.

**Note:** The main app requires database initialization, so widget tests need special setup. The current test file includes simple placeholder tests.

For full integration testing, you would need to:
1. Mock the database service
2. Use packages like `mockito` or `mocktail`
3. Create unit tests for individual components

**To run tests:**
```bash
flutter test
```

For now, the basic test verifies that your Flutter testing setup is working correctly.
