import 'dart:math';

import 'package:centavizers/models/gift_card/gift_card_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class FloatingBrandIcons extends StatefulWidget {
  final List<Brands> brands;

  const FloatingBrandIcons({
    super.key,
    required this.brands,
  });

  @override
  State<FloatingBrandIcons> createState() => _FloatingBrandIconsState();
}

class _FloatingBrandIconsState extends State<FloatingBrandIcons>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;


  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      widget.brands.length,
          (index) => AnimationController(
        duration: Duration(milliseconds: 2000 + (index * 200)),
        vsync: this,
      ),
    );

    // Start floating animations with staggered delays
    for (int i = 0; i < _controllers.length; i++) {
      Future.delayed(Duration(milliseconds: i * 100), () {
        if (mounted) {
          _controllers[i].repeat(reverse: true);
        }
      });
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: GridView.builder(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: widget.brands.length,
          gridDelegate: const  SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 20,
            mainAxisSpacing: 20, // space between rows
            childAspectRatio: 1,
          ),
          itemBuilder: (BuildContext context, int index){
            final brand = widget.brands[index];
            return _buildFloatingBrandIcon(brand, index);
          }),
    );
  }

  Widget _buildFloatingBrandIcon(Brands brand, int index) {
    return AnimatedBuilder(
      animation: _controllers[index],
      builder: (context, child) {
        final floatValue = _controllers[index].value;
        final yOffset = (floatValue - 0.5) * 12; // ±6 pixels float range

        return Transform.translate(
          offset: Offset(0, yOffset),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: RadialGradient(
                colors: [
                  const Color(0xFFFF9900).withOpacity(0.2),
                  const Color(0xFFFF9900).withOpacity(0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xFFFF9900).withOpacity(0.3),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFF9900).withOpacity(0.2),
                  blurRadius: 8 + (floatValue * 4), // Dynamic shadow
                  offset: Offset(0, 2 + (floatValue * 2)),
                ),
              ],
            ),
            child: Center(
              child: AnimatedScale(
                duration: const Duration(milliseconds: 200),
                scale: 1.0 + (floatValue * 0.1), // Gentle breathing scale
                child: Image.network(
                  brand.imageUrl ?? "",
                  fit: BoxFit.fill,
                  height: 35,
                  width: 35,
                ),
              ),
            ),
          ),
        )
            .animate()
            .fadeIn(
          duration: Duration(milliseconds: 400 + (index * 100)),
          delay: Duration(milliseconds: 200 + (index * 50)),
        )
            .scale(
          begin: const Offset(0.8, 0.8),
          duration: Duration(milliseconds: 500 + (index * 100)),
          delay: Duration(milliseconds: 200 + (index * 50)),
          curve: Curves.elasticOut,
        );
      },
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
}