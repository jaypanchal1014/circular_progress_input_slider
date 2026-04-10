import 'package:flutter/material.dart';
import 'package:flutter_circular_progess_input_slider/flutter_circular_progess_input_slider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: DemoPage());
  }
}

class DemoPage extends StatefulWidget {
  const DemoPage({super.key});

  @override
  State<DemoPage> createState() => _DemoPageState();
}

class _DemoPageState extends State<DemoPage> {
  double value = 50;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Circular Slider Example")),

      body: Center(
        child: CircularSlider(
          value: value,

          onChanged: (v) {
            setState(() {
              value = v;
            });
          },
          color: Colors.red,
          max: 100,
          size: 185,
          strokeWidth: 20,
          divisions: 10,
          centerWidget: Text(
            "progress\n${value.toInt()}%",
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
