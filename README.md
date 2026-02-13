# 🏨 Hotel Management System - Flutter

A beautiful, modern Hotel Management System built with Flutter featuring stunning UI/UX with Material Design 3.

## ✨ Features

### 📊 Dashboard
- Real-time statistics with beautiful gradient cards
- Total rooms, occupied rooms, available rooms
- Total guests and active bookings
- Occupancy rate calculation
- Recent bookings list

### 👥 Guest Management
- Add, edit, and delete guests
- Search functionality
- Complete guest information tracking
- Beautiful card-based UI

### 🏠 Room Management
- Grid view with status indicators
- Filter by room type and status
- Room types: Single, Double, Suite, Deluxe
- Status tracking: Available, Occupied, Maintenance
- Price management

### 📅 Reservations
- View all reservations
- Booking status tracking
- Color-coded status badges
- Complete booking details

### 🔄 Check In/Out
- Tabbed interface
- Today's scheduled operations
- One-click processing
- Automatic status updates

### 📈 Reports & Analytics
- Revenue tracking
- Booking statistics
- Room type analysis
- Occupancy data

## 📱 Platform Support

✅ **Works on ALL platforms!**
- Android
- iOS
- Windows
- macOS
- Linux
- **Web** (Chrome, Firefox, Safari, Edge)

## 🛠️ Technical Stack

- **Flutter 3.0+**
- **SharedPreferences** - Cross-platform storage
- **Material Design 3**
- **Intl** - Date formatting

## 📦 Installation

### Prerequisites
- Flutter SDK 3.0+
- Your preferred IDE (VS Code or Android Studio)

### Setup Steps

1. **Extract the project**

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   # Auto-detect platform
   flutter run
   
   # Specific platforms
   flutter run -d chrome    # Web
   flutter run -d windows   # Windows
   flutter run -d macos     # macOS
   flutter run -d android   # Android
   flutter run -d ios       # iOS
   ```

## 🚀 Quick Start

```bash
cd hotel_management_flutter
flutter pub get
flutter run -d chrome  # For web
# OR
flutter run -d windows # For desktop
```

That's it! The app will launch with 7 sample rooms pre-loaded.

## 🎨 Design Features

- Material Design 3
- Beautiful gradients
- Smooth animations
- Card-based layouts
- Responsive design
- Color-coded status indicators

## 📁 Project Structure

```
lib/
├── main.dart
├── models/
│   ├── guest.dart
│   ├── room.dart
│   ├── reservation.dart
│   └── payment.dart
├── screens/
│   ├── dashboard_screen.dart
│   ├── guests_screen.dart
│   ├── rooms_screen.dart
│   ├── reservations_screen.dart
│   ├── checkin_checkout_screen.dart
│   └── reports_screen.dart
├── services/
│   └── storage_service.dart
└── widgets/
    └── stat_card.dart
```

## 💾 Data Storage

Uses **SharedPreferences** for cross-platform data persistence:
- Works on mobile, desktop, AND web
- JSON-based storage
- Auto-incrementing IDs
- Fast and reliable

## 🎯 Usage

### Adding a Guest
1. Navigate to **Guests**
2. Click **Add Guest**
3. Fill in details
4. Click **Save**

### Managing Rooms
1. Navigate to **Rooms**
2. Use filters for specific types/statuses
3. Click cards to edit
4. Add new rooms as needed

### Check-In Process
1. Navigate to **Check In/Out**
2. View today's check-ins
3. Click **Check In** button
4. Room status updates automatically

### View Reports
1. Navigate to **Reports**
2. See revenue statistics
3. Review room type analysis

## 🚀 Building for Release

### Web
```bash
flutter build web
# Output: build/web/
```

### Android
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/
```

### Windows
```bash
flutter build windows --release
# Output: build/windows/runner/Release/
```

## 🎨 Color Palette

- Primary: #2C3E50 (Dark Blue-Gray)
- Success: #2ECC71 (Green)
- Info: #3498DB (Blue)
- Warning: #F39C12 (Orange)
- Danger: #E74C3C (Red)
- Purple: #9B59B6
- Turquoise: #1ABC9C

## 📝 License

This project is open source and available under the MIT License.

---

**Built with ❤️ using Flutter & Material Design 3**
