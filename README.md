# Circular Slider (Simple Flutter Widget)

A lightweight and beginner-friendly **Circular Slider widget for Flutter**.
This widget allows users to change a value by dragging around a circular progress indicator.

The goal of this widget is to provide a **simple and easy-to-understand circular slider** without complex configuration.

---

## ✨ Features

* 🎯 Drag around the circle to change value
* 🔢 Optional **divisions (step values)**
* 🎨 Custom progress color
* 📏 Adjustable size and stroke width
* 🧩 Custom **center widget / text**
* ⚡ Lightweight and easy to integrate

---

# demo


https://github.com/user-attachments/assets/6d9375d8-e481-4b9f-a444-524e2f11abcf



# 📦 Installation

Add the dependency to your **pubspec.yaml**

```yaml
dependencies:
  flutter_circular_progess_input_slider:
     path: ../
```

Then run:

```bash
flutter pub get
```

Import the package:

```dart
import 'package:circular_slider/circular_slider.dart';
```

---

# 🚀 Basic Usage

```dart
CircularSlider(
  value: 30,
  onChanged: (value) {
    print(value);
  },
)
```

---

# 🎛 With Divisions

Divisions allow the slider to move in **fixed steps**.

```dart
CircularSlider(
  value: 20,
  divisions: 10,
  onChanged: (value) {
    print(value);
  },
)
```

Example result when `max = 100` and `divisions = 10`:

```
0 → 10 → 20 → 30 → 40 → ... → 100
```

---

# 🎨 Custom Color

You can customize the slider color.

```dart
CircularSlider(
  value: 40,
  color: Colors.orange,
  onChanged: (value) {},
)
```

---

# 🧩 Custom Center Widget

You can display any widget inside the slider.

```dart
CircularSlider(
  value: 60,
  centerWidget: Text(
    "Volume",
    style: TextStyle(fontSize: 18),
  ),
  onChanged: (value) {},
)
```

Example with percentage:

```dart
CircularSlider(
  value: 75,
  centerWidget: Text(
    "75%",
    style: TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.bold,
    ),
  ),
  onChanged: (value) {},
)
```

---

# ⚙️ Properties

| Property     | Type             | Description                         |
| ------------ | ---------------- | ----------------------------------- |
| value        | double           | Current slider value                |
| max          | double           | Maximum slider value (default: 100) |
| size         | double           | Diameter of the circular slider     |
| strokeWidth  | double           | Thickness of the circle             |
| color        | Color            | Progress color                      |
| divisions    | int?             | Number of steps                     |
| centerWidget | Widget?          | Custom widget in center             |
| onChanged    | Function(double) | Called when value changes           |

---

# 📱 Example

```dart
double sliderValue = 40;

CircularSlider(
  value: sliderValue,
  divisions: 10,
  color: Colors.blue,
  onChanged: (v) {
    setState(() {
      sliderValue = v;
    });
  },
)
```

---

# 📄 License

MIT License

Copyright (c) 2026 Excelsior Technologies

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

