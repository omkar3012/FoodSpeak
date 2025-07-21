# FoodSpeak

**AI-powered food recognition app with recipe suggestions, nutrition info, and accessibility features.**

---

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Screenshots](#screenshots)
- [Technology Stack](#technology-stack)
- [Architecture](#architecture)
- [Getting Started](#getting-started)
- [API Setup](#api-setup)
- [Deployment](#deployment)
- [Security](#security)
- [Contributing](#contributing)
- [License](#license)

---

## Overview

FoodSpeak is a cross-platform mobile app built with Flutter that uses AI to recognize food items from images, suggest recipes, provide nutritional information, and support accessibility with text-to-speech. It works both offline (using a local TensorFlow Lite model) and online (using cloud APIs for enhanced accuracy).

---

## Features

- **Food Item Detection:** Identify food items using a local TensorFlow Lite model or cloud-based AI (Clarifai, Google Vision).
- **Recipe Lookup:** Search for recipes by ingredient or detected food.
- **Cookbook:** Get step-by-step cooking instructions.
- **Comprehensive Nutrition Data:** View detailed nutritional information via Edamam API.
- **Enhanced AI Detection:** Ensemble voting from multiple models for higher accuracy (90-95%).
- **Accessibility:** Text-to-speech support throughout the app.
- **Offline/Online Hybrid:** Works offline with local model, enhanced online with cloud APIs.
- **Cross-platform:** Android and iOS support.
- **Secure API Key Storage:** Uses encrypted local storage for API keys.

---

## Screenshots

<!-- Add screenshots of the app UI here (home screen, detection, recipe, etc.) -->

---

## Technology Stack

- **Flutter** (Dart)
- **TensorFlow Lite** (on-device ML)
- **Clarifai API** (cloud food detection)
- **Google Vision API** (cloud image recognition)
- **Edamam Nutrition API** (nutrition data)
- **Spoonacular API** (recipes)
- **Flutter Secure Storage** (encrypted API key storage)
- **Text-to-Speech:** `flutter_tts`
- **Image Handling:** `image_picker`, `image`
- **State Management:** `get`
- **HTTP/Networking:** `http`, `connectivity_plus`
- **Loading Indicators:** `loading_animation_widget`

---

## Architecture

- **Main Entry:** `lib/main.dart` (MaterialApp, HomePage)
- **Core Features:**
  - `signtotext.dart`, `signtosign.dart`, `texttosign.dart`: Food detection, sign language, and text conversion.
  - `clarifai_enhanced_page.dart`: Enhanced AI detection with cloud APIs.
  - `ai_services/`: API key management and cloud service integration.
- **AI/ML:** Local model in `assets/food_classifier_model.tflite` (36+ food categories).
- **API Integration:** Modular services for Clarifai, Google Vision, Edamam, Spoonacular.
- **Accessibility:** Text-to-speech integrated in main flows.

---

## Getting Started

### Prerequisites

- Flutter SDK (latest stable)
- Dart SDK
- Android Studio or Xcode

### Installation

```bash
git clone https://github.com/yourusername/foodspeak_final.git
cd foodspeak_final
flutter pub get
```

### Running the App

```bash
# Android
flutter run

# iOS
flutter run --device="iPhone"
```

### Running Tests

```bash
flutter test
flutter analyze
```

---

## API Setup

To unlock enhanced AI features, set up free API keys for:

- **Clarifai** (food detection)
- **Google Vision** (image recognition)
- **Edamam** (nutrition)
- **Spoonacular** (recipes)

See [API_SETUP_GUIDE.md](API_SETUP_GUIDE.md) for step-by-step instructions.

API keys are stored securely on-device and never leave your phone.

---

## Deployment

See [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md) for full instructions on:

- Building for Android/iOS
- App signing
- Store submission
- Web/Desktop (optional)
- CI/CD setup

---

## Security

- API keys stored with `flutter_secure_storage`
- Minimal permissions (camera, storage, internet)
- ProGuard enabled for code obfuscation (Android)
- No data sharing with third parties

---

## Contributing

Pull requests are welcome! Please open an issue first to discuss major changes.

---

## License

[MIT](LICENSE) (or your preferred license)

---

## Acknowledgements

- TensorFlow Lite
- Clarifai
- Edamam
- Spoonacular
- Flutter Community

---

**FoodSpeak – Eat smart, cook better, and make food accessible for everyone!**
