#!/bin/bash

# Heltivo Development Script

echo "🏥 Heltivo Development Helper"
echo "============================"

case "$1" in
  "setup")
    echo "📦 Installing dependencies..."
    flutter pub get
    echo "🔧 Generating Realm models..."
    dart run realm generate
    echo "✅ Setup complete!"
    ;;
  "run")
    echo "🚀 Running app..."
    flutter run
    ;;
  "web")
    echo "🌐 Running on web..."
    flutter run -d web-server --web-port=8080
    ;;
  "build")
    echo "🔨 Building for production..."
    flutter build apk --release
    echo "📱 APK built successfully!"
    ;;
  "test")
    echo "🧪 Running tests..."
    flutter test
    ;;
  "analyze")
    echo "🔍 Analyzing code..."
    flutter analyze
    ;;
  "clean")
    echo "🧹 Cleaning project..."
    flutter clean
    flutter pub get
    dart run realm generate
    echo "✨ Project cleaned!"
    ;;
  *)
    echo "Usage: $0 {setup|run|web|build|test|analyze|clean}"
    echo ""
    echo "Commands:"
    echo "  setup   - Install dependencies and generate models"
    echo "  run     - Run the app on connected device"
    echo "  web     - Run the app on web browser"
    echo "  build   - Build APK for production"
    echo "  test    - Run unit tests"
    echo "  analyze - Analyze code for issues"
    echo "  clean   - Clean and reset project"
    ;;
esac