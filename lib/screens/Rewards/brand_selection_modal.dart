import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../models/gift_card/gift_card_model.dart';

class BrandSelectionModal extends StatefulWidget {
  final List<Brands> brands;
  const BrandSelectionModal({required this.brands,super.key});

  @override
  State<BrandSelectionModal> createState() => _BrandSelectionModalState();
}

class _BrandSelectionModalState extends State<BrandSelectionModal>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;



  @override
  void initState() {
    super.initState();
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _slideController.forward();
  }

  @override
  void dispose() {
    _slideController.dispose();
    super.dispose();
  }

  void _selectBrand(String brandCode) async {
    await _slideController.reverse();
    if (mounted) {
      Navigator.of(context).pop(brandCode);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: Container(
        height: MediaQuery.of(context).size.height-100,
        decoration: const BoxDecoration(
          color: Color(0xFF1A1A1A),
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(24),
          ),
        ),
        child: Column(
          children: [
            // Handle
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Header
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Text(
                    'Choose Your Brand',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Select where you\'d like to redeem your gift card',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white.withOpacity(0.7),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            // Brand Grid
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1.2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: widget.brands.length ?? 0,
                  itemBuilder: (context, index) {
                    final brand = widget.brands[index];
                    return _buildBrandCard(brand, index);
                  },
                ),
              ),
            ),

            // Cancel Button
            Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.white.withOpacity(0.1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBrandCard(Brands brand, int index) {
    return GestureDetector(
      onTap: () => _selectBrand(brand.brandCode ?? ""),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFFFF9900).withOpacity(0.2),
              const Color(0xFFFF9900).withOpacity(0.1),
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFFFF9900).withOpacity(0.3),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color:const Color(0xFFFF9900).withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFFFF9900).withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Image.network(
                  brand.imageUrl ?? "",
                  fit: BoxFit.fill,
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Brand Name
            Text(
              brand.name ?? "",
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),

            // Description
            // Text(
            //   brand.brandCode ?? "",
            //   style: TextStyle(
            //     fontSize: 12,
            //     color: Colors.white.withOpacity(0.6),
            //   ),
            //   textAlign: TextAlign.center,
            // ),
          ],
        ),
      )
          .animate()
          .fadeIn(
        duration: 400.ms,
        delay: Duration(milliseconds: 100 + (index * 50)),
      )
          .scale(
        begin: const Offset(0.8, 0.8),
        duration: 400.ms,
        delay: Duration(milliseconds: 100 + (index * 50)),
        curve: Curves.elasticOut,
      ),
    );
  }
}