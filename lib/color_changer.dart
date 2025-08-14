import 'dart:math';
import 'package:flutter/material.dart';

class ColorChanger extends StatefulWidget {
  const ColorChanger({super.key});

  @override
  State<ColorChanger> createState() => _ColorChangerState();
}

class _ColorChangerState extends State<ColorChanger> {
  Color _currentColor = Colors.blue;
  List<Color> _colors = [Colors.red,Colors.green,Colors.yellow,Colors.purple];
  Random _random = Random();

  void _chagecolor(){
    _currentColor = _colors[_random.nextInt(_colors.length)];
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _chagecolor,
      child: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.height,
        
        color : _currentColor,
        child : Text('Tap me')
      ),
    );
  }
}