import 'screens/explore_screen.dart';
import 'dart:math' as math;
import 'package:flutter/material.dart';

void main() {
  runApp(const VeloraApp());
}

class VeloraApp extends StatelessWidget {
  const VeloraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Velora',
      theme: ThemeData(
        fontFamily: 'Georgia',
        useMaterial3: true,
      ),
      home: const VeloraHome(),
    );
  }
}

class VeloraHome extends StatelessWidget {
  const VeloraHome({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isSmallScreen = 
    MediaQuery.of(context).size.height < 700;

    return Scaffold(
      backgroundColor: const Color(0xFF211B3A),
      body: Stack(
        children: [
          // Starry night background
          Positioned.fill(
            child: CustomPaint(
              painter: StarPainter(),
            ),
          ),

          // Crescent moon
          Positioned(
            top:  isSmallScreen ? 55 : 105,
            right: isSmallScreen ? 28 :  45,
            child: Icon(
              Icons.nightlight_round,
              size: isSmallScreen ? 58 : 75,
              color: const Color(0xFFE8DDF5),
            ),
          ),

          // Desert landscape
          Positioned.fill(
            child: CustomPaint(
              painter: DesertPainter(),
            ),
          ),

          // Main content
          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding:  EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: isSmallScreen ? 13:17,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Navigation
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'V E L O R A',
                          style: TextStyle(
                            color: Color(0xFFE8DDF5),
                            fontSize: 18,
                            letterSpacing: 3,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Icon(
                          Icons.menu,
                          color: Color(0xFFE8DDF5),
                          size: 28,
                        ),
                      ],
                    ),

                  SizedBox(height: isSmallScreen ? 45 : 110),

                    // Welcome text
                    const Text(
                      'A WORLD BEYOND STORIES',
                      style: TextStyle(
                        color: Color(0xFFC5B3DE),
                        fontSize: 10,
                        letterSpacing: 3,
                      ),
                    ),

                    const SizedBox(height: 20),

                     Text(
                      'Discover a universe\nof endless stories.',
                      style: TextStyle(
                        color: Color(0xFFF3EAF8),
                        fontSize: isSmallScreen ? 32:38,
                        height: 1.2,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    const SizedBox(height: 18),

                    const Text(
                      'Every book is a little world waiting\n'
                      'to be discovered. Find yours among the stars.',
                      style: TextStyle(
                        color: Color(0xFFD0C4DF),
                        fontSize: 14,
                        height: 1.8,
                      ),
                    ),

                     SizedBox(height: isSmallScreen ? 20 : 30),

                    // Explore button
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:(context) =>const ExploreScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFD8CBE8),
                        foregroundColor: const Color(0xFF302444),
                        padding:   EdgeInsets.symmetric(
                          horizontal: 28,
                          vertical: isSmallScreen ? 13 : 17,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Explore Books',
                            style: TextStyle(
                              fontSize: 13,
                              letterSpacing: 1,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 12),
                          Icon(Icons.arrow_forward, size: 17),
                        ],
                      ),
                    ),

                     SizedBox(height: isSmallScreen ? 35 : 150),

                    Center(
                      child: Column(
                        children: [
                          const Icon(
                            Icons.auto_awesome,
                            color: Color(0xFFE8DDF5),
                            size: 23,
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'A Universe of Stories',
                            style: TextStyle(
                              color: Color(0xFFE8DDF5),
                              fontSize: 16,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'LET YOUR IMAGINATION WANDER',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.55),
                              fontSize: 9,
                              letterSpacing: 2,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Draw small stars
class StarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final random = math.Random(12);

    final paint = Paint()
      ..color = const Color(0xFFE8DDF5);

    for (int i = 0; i < 100; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height * 0.85;
      final radius = random.nextDouble() * 1.5 + 0.4;

      canvas.drawCircle(
        Offset(x, y),
        radius,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Draw lavender desert dunes
class DesertPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path1 = Path()
      ..moveTo(0, size.height * 0.70)
      ..quadraticBezierTo(
        size.width * 0.35,
        size.height * 0.57,
        size.width,
        size.height * 0.75,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(
      path1,
      Paint()..color = const Color(0xFF393052),
    );

    final path2 = Path()
      ..moveTo(0, size.height * 0.82)
      ..quadraticBezierTo(
        size.width * 0.55,
        size.height * 0.67,
        size.width,
        size.height * 0.85,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(
      path2,
      Paint()..color = const Color(0xFF75658F),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
