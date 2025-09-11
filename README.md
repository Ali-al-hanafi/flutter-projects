# tween_animations

# 🎨 Flutter Animations Demo

This Flutter project demonstrates **two types of animations**:

1. **CrossFade Animation** – switching smoothly between two widgets.
2. **Tween Animation** – animating values over time to create visual effects.

---

## 📂 Project Structure

lib/
│
├── cross_fade_anim.dart # Custom CrossFade animation widget
├── tween_anim.dart # Custom Tween animation widget
└── main.dart # Entry point with UI showcase

---

## ✨ Features

### 🔹 CrossFadeAnim

- Custom widget built on top of Flutter’s `AnimatedCrossFade`.
- Smoothly transitions between two widgets on tap.
- Supports:
  - Custom `radius` for rounded corners.
  - Configurable `duration` for fade speed.

**Example:**

```dart
CrossFadeAnim(
  widget1: Image.network("https://example.com/image1.jpg"),
  widget2: Image.network("https://example.com/image2.jpg"),
  radius: 30,
  duration: Duration(milliseconds: 500),
)

TweenAnim

Uses TweenAnimationBuilder to animate shadow properties.

Animates:

blurRadius

spreadRadius

offset

Creates a pulsating shadow effect around an image.

Example:

TweenAnim(
  duration: Duration(milliseconds: 1500),
)

#Getting Started:

1. Clone the repository
git clone https://github.com/your-username/flutter-animations-demo.git
cd flutter-animations-demo

2. Install dependencies
flutter pub get

3. Run the app
flutter run

🛠️ Tech Stack

Flutter
 (Material Design)

AnimatedCrossFade

TweenAnimationBuilder

📜 License

This project is open-source under the MIT License.
```
