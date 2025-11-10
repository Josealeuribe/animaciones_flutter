import 'package:flutter/material.dart';
import 'dart:math' show pi;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Animaciones Combinadas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const AnimatedContainerDemo(),
    );
  }
}

class AnimatedContainerDemo extends StatefulWidget {
  const AnimatedContainerDemo({Key? key}) : super(key: key);

  @override
  State<AnimatedContainerDemo> createState() => _AnimatedContainerDemoState();
}

class _AnimatedContainerDemoState extends State<AnimatedContainerDemo> {
  double _width = 150;
  double _height = 150;
  double _borderRadius = 20.0;
  double _opacity = 1.0;
  double _rotation = 0.0;
  Color _startColor = Colors.deepPurple;
  Color _endColor = Colors.pinkAccent;
  Alignment _alignment = Alignment.center;
  bool _isHeart = true;

  void _animateContainer() {
    setState(() {
      // Tamaño
      _width = _width == 150 ? 250 : 150;
      _height = _height == 150 ? 250 : 150;

      // Forma
      _borderRadius = _borderRadius == 20 ? 80 : 20;

      // Opacidad
      _opacity = _opacity == 1.0 ? 0.6 : 1.0;

      // Rotación
      _rotation = _rotation == 0.0 ? pi / 6 : 0.0;

      // Gradiente de color
      _startColor =
          _startColor == Colors.deepPurple ? Colors.orangeAccent : Colors.deepPurple;
      _endColor =
          _endColor == Colors.pinkAccent ? Colors.lightBlueAccent : Colors.pinkAccent;

      // Posición (AnimatedAlign)
      _alignment = _alignment == Alignment.center
          ? Alignment.bottomRight
          : Alignment.center;

      // Cambio de icono (AnimatedSwitcher)
      _isHeart = !_isHeart;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Animaciones Implícitas Avanzadas'),
        elevation: 4,
      ),
      body: AnimatedAlign(
        alignment: _alignment,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutBack,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedRotation(
              turns: _rotation / (2 * pi),
              duration: const Duration(milliseconds: 700),
              curve: Curves.elasticOut,
              child: AnimatedContainer(
                width: _width,
                height: _height,
                duration: const Duration(milliseconds: 700),
                curve: Curves.easeInOutCubic,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [_startColor, _endColor],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(_borderRadius),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.25),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Center(
                  child: AnimatedOpacity(
                    opacity: _opacity,
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeInOut,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 500),
                      transitionBuilder: (child, animation) => ScaleTransition(
                        scale: animation,
                        child: child,
                      ),
                      child: Icon(
                        _isHeart ? Icons.favorite : Icons.star,
                        key: ValueKey(_isHeart),
                        color: Colors.white,
                        size: 60,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: _animateContainer,
              icon: const Icon(Icons.play_arrow),
              label: const Text('Animar'),
              style: ElevatedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 35, vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                elevation: 6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
