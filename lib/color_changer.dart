import 'dart:math';
import 'package:flutter/material.dart';

class ColorChanger extends StatefulWidget {
  const ColorChanger({super.key});

  @override
  State<ColorChanger> createState() => _ColorChangerState();
}

class _ColorChangerState extends State<ColorChanger> {
  final List<Color> _colors = [
    Colors.red,
    Colors.green,
    Colors.yellow,
    Colors.purple,
    Colors.blue,
    Colors.orange,
  ];

  final Random _random = Random();
  late Color _currentColor;

  @override
  void initState() {
    super.initState();
    // เลือกอย่างใดอย่างหนึ่ง:
    // 1) เริ่มจากสีแรกในลิสต์
    // _currentColor = _colors.first;

    // 2) หรือเริ่มที่สีที่ต้องการ เช่น cyanAccent
    _currentColor = Colors.cyanAccent;
  }

  void _changeColor() {
    setState(() {
      Color next;
      do {
        next = _colors[_random.nextInt(_colors.length)];
      } while (next == _currentColor && _colors.length > 1);
      _currentColor = next;
    });
  }

  Color get _textColor =>
      ThemeData.estimateBrightnessForColor(_currentColor) == Brightness.dark
          ? Colors.white
          : Colors.black;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _changeColor,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        width: double.infinity,
        height: 200,
        color: _currentColor,
        alignment: Alignment.center,
        child: Text(
          'Tap me',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: _textColor,
          ),
        ),
      ),
    );
  }
}
