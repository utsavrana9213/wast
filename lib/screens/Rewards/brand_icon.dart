import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class BrandIcon extends StatelessWidget {
  final String brand;
  final double size;
  final Offset position;
  final Duration delay;
  final String? iconImage;

  const BrandIcon({
    super.key,
    required this.brand,
    required this.size,
    required this.position,
    required this.delay,
    required this.iconImage,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: position.dx,
      top: position.dy,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          gradient: _getGradient(),
          borderRadius: BorderRadius.circular(4.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12.0),
            child: Image.network(iconImage ?? "",
             height: 20.0,
              width: 20.0,
              fit: BoxFit.fill,
            ),
          ),
        ),
      )
          .animate(delay: delay)
          .fadeIn(duration: 500.ms)
          .scale(begin: const Offset(0.0, 0.0))
          .then()
          .animate(
        onPlay: (controller) => controller.repeat(),
      )
          .moveY(
        begin: 0,
        end: -8,
        duration: 3000.ms,
        curve: Curves.easeInOut,
      )
          .then()
          .moveY(
        begin: -8,
        end: 0,
        duration: 3000.ms,
        curve: Curves.easeInOut,
      ),
    );
  }

  LinearGradient _getGradient() {
    const List<LinearGradient> gradients = [LinearGradient(
      colors: [Color(0xFFFF9800), Color(0xFFFFC107)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
      LinearGradient(
        colors: [Color(0xFF616161), Color(0xFF424242)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      LinearGradient(
        colors: [Color(0xFF4CAF50), Color(0xFF2E7D32)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      LinearGradient(
        colors: [Color(0xFFE53935), Color(0xFFC62828)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      LinearGradient(
        colors: [Color(0xFF2E7D32), Color(0xFF1B5E20)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      LinearGradient(
        colors: [Color(0xFF2196F3), Color(0xFF00BCD4)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      )
    ];
    Random random = Random();
    int randomIndex = random.nextInt(gradients.length); // Generates a random index within the list's bounds
    LinearGradient randomItem = gradients[randomIndex];

    return randomItem;
  }

  double _getBorderRadius() {
    switch (brand) {
      case 'amazon':
      case 'netflix':
        return size * 0.2;
      default:
        return size * 0.5;
    }
  }


}