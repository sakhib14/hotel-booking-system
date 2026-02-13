# 🔧 TROUBLESHOOTING GUIDE

## Common Errors and Solutions

### Error: "CardTheme can't be assigned to CardThemeData"
**Status:** ✅ FIXED in the new version
**Solution:** Use `CardThemeData` instead of `CardTheme`

### Error: Running on Web (Chrome)
**Status:** ✅ FIXED - Web support added
**Solution:** The new version includes `sqflite_common_ffi_web` for web compatibility

### Error: "flutter: command not found"
**Problem:** Flutter not in PATH
**Solution:**
1. Install Flutter from https://flutter.dev
2. Add Flutter to your system PATH
3. Verify with: `flutter doctor`

### Error: "Package not found" or dependency errors
**Solution:**
```bash
cd hotel_management_flutter
flutter clean
flutter pub get
```

### Error: "Waiting for connection from debug service"
**Solution:**
1. Make sure you have an emulator running or device connected
2. Try: `flutter devices` to see available devices
3. Run with specific device: `flutter run -d <device-id>`

### Error: Build failed on Web
**Solution:**
The new version includes web support. Run:
```bash
flutter clean
flutter pub get
flutter run -d chrome
```

### Error: Database errors on first launch
**Solution:**
This is normal! The app creates the database on first launch. Just wait a few seconds.

## Platform-Specific Issues

### Windows
If you get errors about missing Visual Studio:
1. Install Visual Studio 2022
2. Include "Desktop development with C++" workload
3. Run: `flutter doctor` to verify

### macOS
If you get code signing errors:
1. Open Xcode
2. Go to Preferences → Accounts
3. Add your Apple ID
4. Run: `flutter doctor` to verify

### Linux
If you get errors about missing libraries:
```bash
sudo apt-get install clang cmake ninja-build pkg-config libgtk-3-dev
```

### Android
If emulator won't start:
1. Open Android Studio
2. Tools → AVD Manager
3. Create a new virtual device
4. Start it before running `flutter run`

### iOS (Mac only)
If iOS build fails:
1. Open the ios folder in Xcode
2. Update signing in Xcode
3. Run from Xcode first, then Flutter

## How to Run on Different Platforms

### Android Emulator
```bash
# Start Android Studio
# Start an emulator from AVD Manager
flutter run
# Or: flutter run -d android
```

### iOS Simulator (Mac only)
```bash
open -a Simulator
flutter run -d ios
```

### Chrome (Web)
```bash
flutter run -d chrome
```

### Windows Desktop
```bash
flutter run -d windows
```

### macOS Desktop
```bash
flutter run -d macos
```

### Linux Desktop
```bash
flutter run -d linux
```

## Performance Issues

### App is slow
1. Make sure you're running in Release mode for production:
   ```bash
   flutter run --release
   ```
2. Debug mode is intentionally slower for development

### Hot reload not working
1. Save the file (Ctrl+S / Cmd+S)
2. Press 'r' in the terminal
3. If still not working, press 'R' for hot restart
4. Last resort: Stop and run again

## Database Issues

### "Table already exists" error
The app handles this automatically, but if you see it:
```bash
# Uninstall the app completely
# Then run again
flutter run
```

### No data showing
1. Check if sample data was inserted (7 rooms should appear)
2. Try adding a guest manually
3. Check the console for database errors
4. Try: `flutter clean` and run again

## Compilation Errors

### "Null safety" errors
This project uses null safety. Make sure:
- Flutter SDK is 3.0 or higher
- All dependencies are null-safe compatible

### Import errors
Make sure all files are in correct locations:
```
lib/
  main.dart
  models/
    guest.dart
    room.dart
    reservation.dart
    payment.dart
  screens/
    dashboard_screen.dart
    guests_screen.dart
    rooms_screen.dart
    reservations_screen.dart
    checkin_checkout_screen.dart
    reports_screen.dart
  services/
    database_service.dart
  widgets/
    stat_card.dart
```

## Getting Help

### Check Flutter Installation
```bash
flutter doctor -v
```
This shows all potential issues.

### Check Available Devices
```bash
flutter devices
```

### Clean and Rebuild
```bash
flutter clean
flutter pub get
flutter run
```

### Check Dependencies
```bash
flutter pub outdated
```

### Enable Verbose Logging
```bash
flutter run -v
```

## Still Having Issues?

1. **Read the error message carefully** - It usually tells you what's wrong
2. **Check Flutter version**: `flutter --version` (should be 3.0+)
3. **Update Flutter**: `flutter upgrade`
4. **Check the README.md** for detailed documentation
5. **Google the exact error message** - Often someone has solved it
6. **Check Flutter documentation**: https://flutter.dev/docs

## Quick Fixes Checklist

- [ ] Run `flutter doctor` and fix all issues
- [ ] Run `flutter clean`
- [ ] Run `flutter pub get`
- [ ] Make sure device/emulator is running
- [ ] Try `flutter run` again
- [ ] Check that all files are in correct folders
- [ ] Verify Flutter version is 3.0+
- [ ] Restart VS Code / Android Studio if using

## Success Indicators

✅ You should see:
- Dark sidebar on the left
- 6 navigation menu items
- Gradient stat cards on dashboard
- 7 sample rooms in the Rooms screen
- No error messages in console

If you see all of these, the app is working correctly! 🎉

---

**Remember:** The first run takes longer as it builds everything. Subsequent runs are much faster with hot reload!
