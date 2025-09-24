import 'dart:math' as math;
import 'package:flutter/material.dart';

class AssignmentPage extends StatefulWidget {
  const AssignmentPage({super.key});

  @override
  State<AssignmentPage> createState() => _AssignmentPageState();
}

class _AssignmentPageState extends State<AssignmentPage> {
  int _shapeIndex = 0;

  final List<Map<String, dynamic>> _shapes = [
    {'name': 'Wave', 'clipper': WaveClipper()},
    {'name': 'Circle', 'clipper': CircleClipper()},
    {'name': 'Triangle', 'clipper': TriangleClipper()},
    {'name': 'Star', 'clipper': StarClipper()},
    {'name': 'Thunder', 'clipper': ThunderClipper()},
    {'name': 'Heart', 'clipper': HeartClipper()},
    {'name': 'Diamond', 'clipper': DiamondClipper()},
    {'name': 'Hexagon', 'clipper': HexagonClipper()},
    {'name': 'Cloud', 'clipper': CloudClipper()},
    {'name': 'Kite', 'clipper': KiteClipper()}, 
  ];

  void _nextShape() {
    setState(() {
      _shapeIndex = (_shapeIndex + 1) % _shapes.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final shape = _shapes[_shapeIndex];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Assignment — Clippers'),
        backgroundColor: const Color.fromARGB(255, 51, 33, 243),
      ),
      body: Stack(
        children: [
          Container(
            color: Colors.black,
            width: double.infinity,
            height: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 350),
                  transitionBuilder: (child, anim) => FadeTransition(
                    opacity: anim,
                    child: ScaleTransition(scale: anim, child: child),
                  ),
                  child: ClipPath(
                    key: ValueKey<int>(_shapeIndex),
                    clipper: shape['clipper'] as CustomClipper<Path>,
                    child: Container(
                      width: 320,
                      height: 260,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.purple.shade400,
                            Colors.pinkAccent.shade200,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black45,
                            blurRadius: 18,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'Shape: ${shape['name']}',
                  style: const TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ],
            ),
          ),

          // Floating Action Button placed at right center
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: FloatingActionButton(
                onPressed: _nextShape,
                backgroundColor: const Color.fromARGB(255, 51, 33, 243),
                child: const Icon(Icons.skip_next, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Clippers 

class WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final p = Path();
    p.lineTo(0, size.height - 40);
    p.quadraticBezierTo(
      size.width * 0.25,
      size.height,
      size.width * 0.5,
      size.height - 40,
    );
    p.quadraticBezierTo(
      size.width * 0.75,
      size.height - 80,
      size.width,
      size.height - 40,
    );
    p.lineTo(size.width, 0);
    p.close();
    return p;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class CircleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    return Path()..addOval(Rect.fromLTWH(0, 0, size.width, size.height));
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class TriangleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final p = Path();
    p.moveTo(size.width / 2, 0);
    p.lineTo(size.width, size.height);
    p.lineTo(0, size.height);
    p.close();
    return p;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class StarClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final Path path = Path();
    final cx = size.width / 2;
    final cy = size.height / 2;
    final outer = math.min(size.width, size.height) * 0.45;
    final inner = outer * 0.45;
    const points = 5;
    for (int i = 0; i < points * 2; i++) {
      final angle = -math.pi / 2 + (i * math.pi / points);
      final r = (i.isEven) ? outer : inner;
      final x = cx + r * math.cos(angle);
      final y = cy + r * math.sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class ThunderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final p = Path();
    p.moveTo(size.width * 0.45, 0);
    p.lineTo(size.width * 0.65, size.height * 0.35);
    p.lineTo(size.width * 0.50, size.height * 0.35);
    p.lineTo(size.width * 0.70, size.height);
    p.lineTo(size.width * 0.35, size.height * 0.60);
    p.lineTo(size.width * 0.55, size.height * 0.60);
    p.close();
    return p;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class HeartClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final w = size.width;
    final h = size.height;
    final Path p = Path();
    p.moveTo(w / 2, h); // bottom tip
    p.cubicTo(w * 1.1, h * 0.5, w * 0.8, h * 0.2, w / 2, h * 0.45);
    p.cubicTo(w * 0.2, h * 0.2, -w * 0.1, h * 0.5, w / 2, h);
    p.close();

    return p;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class DiamondClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final p = Path();
    p.moveTo(size.width / 2, 0);
    p.lineTo(size.width, size.height / 2);
    p.lineTo(size.width / 2, size.height);
    p.lineTo(0, size.height / 2);
    p.close();
    return p;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class HexagonClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final w = size.width;
    final h = size.height;
    final p = Path();
    p.moveTo(w * 0.25, 0);
    p.lineTo(w * 0.75, 0);
    p.lineTo(w, h * 0.5);
    p.lineTo(w * 0.75, h);
    p.lineTo(w * 0.25, h);
    p.lineTo(0, h * 0.5);
    p.close();
    return p;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class CloudClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final p = Path();
    final w = size.width;
    final h = size.height;

    p.addOval(
      Rect.fromCircle(center: Offset(w * 0.28, h * 0.5), radius: w * 0.18),
    );
    p.addOval(
      Rect.fromCircle(center: Offset(w * 0.5, h * 0.42), radius: w * 0.22),
    );
    p.addOval(
      Rect.fromCircle(center: Offset(w * 0.72, h * 0.5), radius: w * 0.18),
    );
    p.addRect(Rect.fromLTRB(w * 0.22, h * 0.5, w * 0.78, h * 0.85));
    return p;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

//   Kite Clipper
class KiteClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final p = Path();
    p.moveTo(size.width / 2, 0);          // Top
    p.lineTo(size.width, size.height / 3); // Right
    p.lineTo(size.width / 2, size.height); // Bottom
    p.lineTo(0, size.height / 3);          // Left
    p.close();
    return p;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
