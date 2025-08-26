import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Map myColors = {
    'Vert': Colors.green,
    'Bleu': Colors.blue,
    'Jaune': Colors.yellow,
    'Orange': Colors.orange,
    'Violet': Colors.purple,
    'Marron': Colors.brown,
  };

  int i = 0;
  String _currentColorName = 'Rouge';
  Color _currentColor = Colors.red;

  void _changeColor() {
    setState(() {
      List colorNames = myColors.keys.toList();
      _currentColorName = colorNames[i];
      _currentColor = myColors[_currentColorName]!;
      i = (i + 1) % colorNames.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dojo 1'),
      ),
      body: Center(
        child: TextButton(
          onPressed: _changeColor,
          child: Text(
            _currentColorName,
            style: TextStyle(
              color: Colors.white,
              backgroundColor: _currentColor,
              fontSize: 30,
            ),
          ),
        ),
      ),
    );
  }
}