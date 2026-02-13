#!/bin/bash

# Hotel Management System - Flutter Setup Script

echo "🏨 Hotel Management System - Flutter Setup"
echo "=========================================="
echo ""

# Check if Flutter is installed
if ! command -v flutter &> /dev/null
then
    echo "❌ Flutter is not installed. Please install Flutter first:"
    echo "   https://flutter.dev/docs/get-started/install"
    exit 1
fi

echo "✅ Flutter found: $(flutter --version | head -n 1)"
echo ""

# Create project directory structure
echo "📁 Creating project structure..."
PROJECT_NAME="hotel_management_system"

# Check if project already exists
if [ -d "$PROJECT_NAME" ]; then
    echo "⚠️  Project directory already exists!"
    read -p "Do you want to overwrite? (y/n): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Setup cancelled."
        exit 0
    fi
    rm -rf "$PROJECT_NAME"
fi

# Create Flutter project
echo "Creating Flutter project..."
flutter create "$PROJECT_NAME"
cd "$PROJECT_NAME"

# Create directory structure
echo "Creating directories..."
mkdir -p lib/models
mkdir -p lib/screens
mkdir -p lib/services
mkdir -p lib/widgets

echo ""
echo "📋 Next Steps:"
echo "1. Copy all provided .dart files to the appropriate directories:"
echo "   - main.dart → lib/"
echo "   - models/*.dart → lib/models/"
echo "   - screens/*.dart → lib/screens/"
echo "   - services/*.dart → lib/services/"
echo "   - widgets/*.dart → lib/widgets/"
echo ""
echo "2. Replace pubspec.yaml with the provided one"
echo ""
echo "3. Run: flutter pub get"
echo ""
echo "4. Run: flutter run"
echo ""
echo "✨ Your project structure is ready!"
echo ""
echo "Project location: $(pwd)"
