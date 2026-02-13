# Testing Guide for Hotel Management System

## Test Files

The project includes basic widget tests in `test/widget_test.dart`.

## Running Tests

### Run All Tests
```bash
flutter test
```

### Run Tests with Coverage
```bash
flutter test --coverage
```

### Run Specific Test File
```bash
flutter test test/widget_test.dart
```

## Current Tests

The basic tests verify:
- ✅ App structure and theming
- ✅ Color values
- ✅ Basic widget rendering

## Why Not Testing HotelManagementApp Directly?

The main app (`HotelManagementApp`) requires database initialization, which makes it complex to test in unit tests. Here are the options:

### Option 1: Mock the Database (Recommended for Unit Tests)

Create a mock database service:

```dart
// test/mocks/mock_database_service.dart
import 'package:mockito/mockito.dart';
import 'package:hotel_management_system/services/database_service.dart';

class MockDatabaseService extends Mock implements DatabaseService {
  @override
  Future<Database> get database async {
    // Return mock database
  }
}
```

Then use it in tests:
```dart
testWidgets('App with mock database', (tester) async {
  // Initialize with mock
  await tester.pumpWidget(const HotelManagementApp());
  await tester.pumpAndSettle();
  
  expect(find.text('Dashboard'), findsOneWidget);
});
```

### Option 2: Integration Tests (Recommended for Full App Testing)

Integration tests run the actual app:

```bash
# Create integration test
mkdir -p integration_test
```

Create `integration_test/app_test.dart`:
```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:hotel_management_system/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Full app test', (tester) async {
    app.main();
    await tester.pumpAndSettle();
    
    // Test dashboard appears
    expect(find.text('Dashboard'), findsOneWidget);
    
    // Test navigation
    await tester.tap(find.text('Guests'));
    await tester.pumpAndSettle();
    
    expect(find.text('Guests Management'), findsOneWidget);
  });
}
```

Run integration tests:
```bash
flutter test integration_test/app_test.dart
```

### Option 3: Skip Database in Tests

Modify main.dart to skip database initialization in tests:

```dart
void main({bool isTest = false}) async {
  WidgetsFlutterBinding.ensureInitialized();
  
  if (!isTest) {
    if (kIsWeb) {
      databaseFactory = databaseFactoryFfiWeb;
    }
    await DatabaseService.instance.database;
  }
  
  runApp(const HotelManagementApp());
}
```

## Adding More Tests

### Model Tests

Create `test/models/guest_test.dart`:
```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_management_system/models/guest.dart';

void main() {
  test('Guest model creation', () {
    final guest = Guest(
      name: 'John Doe',
      contact: '1234567890',
      registrationDate: '2024-01-01',
    );
    
    expect(guest.name, 'John Doe');
    expect(guest.contact, '1234567890');
  });
  
  test('Guest to/from map', () {
    final guest = Guest(
      guestId: 1,
      name: 'John Doe',
      contact: '1234567890',
      email: 'john@example.com',
      registrationDate: '2024-01-01',
    );
    
    final map = guest.toMap();
    final newGuest = Guest.fromMap(map);
    
    expect(newGuest.name, guest.name);
    expect(newGuest.email, guest.email);
  });
}
```

### Widget Tests

Create `test/widgets/stat_card_test.dart`:
```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_management_system/widgets/stat_card.dart';

void main() {
  testWidgets('StatCard displays correctly', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: StatCard(
            title: 'Test',
            value: '100',
            icon: Icons.hotel,
            color: Colors.blue,
          ),
        ),
      ),
    );
    
    expect(find.text('Test'), findsOneWidget);
    expect(find.text('100'), findsOneWidget);
    expect(find.byIcon(Icons.hotel), findsOneWidget);
  });
}
```

## Dependencies for Testing

Add to `pubspec.yaml`:
```yaml
dev_dependencies:
  flutter_test:
    sdk: flutter
  mockito: ^5.4.0
  build_runner: ^2.4.0
  integration_test:
    sdk: flutter
```

## Test Coverage

Generate coverage report:
```bash
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
```

View in browser:
```bash
open coverage/html/index.html  # macOS
start coverage/html/index.html # Windows
xdg-open coverage/html/index.html # Linux
```

## Best Practices

1. **Keep tests simple** - Test one thing at a time
2. **Mock external dependencies** - Database, network, etc.
3. **Use descriptive test names** - Clearly state what's being tested
4. **Group related tests** - Use `group()` to organize tests
5. **Test edge cases** - Empty data, null values, errors
6. **Run tests before committing** - Ensure nothing breaks

## Current Status

✅ Basic widget tests working
⚠️ Database-dependent tests need mocking
📝 Integration tests recommended for full app testing

## Quick Test Commands

```bash
# Run all tests
flutter test

# Run with verbose output
flutter test --verbose

# Run specific file
flutter test test/widget_test.dart

# Watch mode (re-run on changes)
flutter test --watch

# Generate coverage
flutter test --coverage
```

---

**Note:** The basic tests provided are sufficient for CI/CD. For comprehensive testing, implement the mocking strategy or integration tests as described above.
