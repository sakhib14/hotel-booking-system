# 🐛 Common Issues & Quick Fixes

## Issue: "MyApp not found" in test file

**Error Message:**
```
There is a red line under MyApp
```

**Cause:** 
The default Flutter test file looks for `MyApp`, but our app class is called `HotelManagementApp`.

**✅ FIXED:** 
The test file has been updated to work with this project.

---

## Issue: CardTheme Type Error

**Error Message:**
```
Error: The argument type 'CardTheme' can't be assigned to the parameter type 'CardThemeData?'
```

**✅ FIXED:** 
Changed to `CardThemeData` in main.dart

---

## Issue: Web Build Fails

**Error Message:**
```
Failed to compile application
```

**✅ FIXED:**
- Added `sqflite_common_ffi_web` package
- Updated main.dart with web initialization
- Now fully compatible with web, mobile, and desktop

---

## Issue: "flutter: command not found"

**Solution:**
1. Install Flutter from https://flutter.dev
2. Add Flutter to your PATH
3. Restart terminal
4. Verify: `flutter doctor`

---

## Issue: Red squiggly lines in IDE

**If you see red lines but app runs fine:**

1. **In VS Code:**
   - Press `Ctrl+Shift+P` (or `Cmd+Shift+P` on Mac)
   - Type "Dart: Restart Analysis Server"
   - Press Enter

2. **In Android Studio:**
   - File → Invalidate Caches / Restart
   - Choose "Invalidate and Restart"

3. **General Fix:**
   ```bash
   flutter clean
   flutter pub get
   ```
   Then restart your IDE

---

## Issue: Import errors (red lines on imports)

**If you see errors like:**
```
Target of URI doesn't exist
```

**Solution:**
1. Make sure all files are in the correct folders:
   ```
   lib/
     main.dart
     models/
     screens/
     services/
     widgets/
   ```

2. Run:
   ```bash
   flutter pub get
   ```

3. Restart IDE or analysis server

---

## Issue: Database errors on first run

**This is normal!** The app creates the database on first launch.

If you see database-related errors:
1. Wait a few seconds for initialization
2. If persists, uninstall app completely
3. Run again: `flutter run`

---

## Issue: "Waiting for connection..." hangs

**Solution:**
1. Make sure you have a device/emulator running
2. Check with: `flutter devices`
3. Kill the process (Ctrl+C)
4. Try specific device: `flutter run -d <device-id>`

---

## Issue: Hot reload not working

**Quick fixes:**
1. Press 'r' in terminal (lowercase)
2. Press 'R' for hot restart (uppercase)
3. Save the file first (Ctrl+S / Cmd+S)
4. If still stuck, stop and run again

---

## Issue: Gradle errors (Android)

**Error about Gradle version or compatibility:**

**Solution:**
1. Open `android/build.gradle`
2. Update Gradle version to latest
3. Run: `flutter clean`
4. Run: `flutter pub get`
5. Try again: `flutter run`

---

## Issue: Slow build times

**First build is always slow** (can take 5-10 minutes)

**Speed up subsequent builds:**
1. Use hot reload ('r') instead of full rebuild
2. Run in debug mode for development
3. Keep emulator/device running
4. Use `--no-sound-null-safety` if needed (not recommended)

---

## Issue: "Module not found" errors

**Solution:**
```bash
cd hotel_management_flutter
flutter clean
rm -rf .dart_tool
flutter pub get
flutter run
```

---

## When All Else Fails

**Nuclear Option (Full Reset):**
```bash
flutter clean
rm -rf .dart_tool/
rm -rf build/
rm -rf .flutter-plugins
rm -rf .flutter-plugins-dependencies
flutter pub get
flutter run
```

---

## ✅ Verification Checklist

App is working correctly if you can:
- [ ] See the dark sidebar on the left
- [ ] See "Hotel Manager" at the top of sidebar
- [ ] Click through all 6 menu items
- [ ] See gradient stat cards on Dashboard
- [ ] See 7 sample rooms in Rooms screen
- [ ] Add a test guest successfully
- [ ] No red error messages in console

If you can do all of these, **you're good to go!** 🎉

---

## Still Having Problems?

1. **Check Flutter version:** `flutter --version` (should be 3.0+)
2. **Run:** `flutter doctor -v` (fix all issues shown)
3. **Read the error message carefully** - it usually tells you what's wrong
4. **Google the exact error** - someone has probably solved it
5. **Check TROUBLESHOOTING.md** for more detailed help

---

**Remember:** Most issues are solved by:
```bash
flutter clean
flutter pub get
flutter run
```

And restarting your IDE! 🔄
