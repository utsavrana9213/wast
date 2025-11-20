import 'package:centavizers/models/gift_card/redeem_gift_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../models/gift_card/gift_card_model.dart';

class RedeemedGiftCardScreen extends StatefulWidget {
  final GiftCards? giftCard;
  final String selectedBrand;
  final RedeemGiftCardModel? model;
  final Brands? brand;
  final String? voucherCode;

  const RedeemedGiftCardScreen({
    super.key,
    required this.giftCard,
    required this.selectedBrand,
    this.model,
    this.brand,
    this.voucherCode,
  });

  @override
  State<RedeemedGiftCardScreen> createState() => _RedeemedGiftCardScreenState();
}

class _RedeemedGiftCardScreenState extends State<RedeemedGiftCardScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _shimmerController;
  late AnimationController _buttonController;
  late Animation<double> _logoScaleAnimation;
  late Animation<double> _shimmerAnimation;
  late Animation<double> _buttonScaleAnimation;

  // final String giftCardCode = 'GIFT-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}';
  bool _isButtonPressed = false;

  @override
  void initState() {
    super.initState();

    _logoController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _logoScaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: Curves.elasticOut,
    ));

    _shimmerController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    _shimmerAnimation = Tween<double>(
      begin: -1.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _shimmerController,
      curve: Curves.easeInOut,
    ));

    _buttonController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _buttonScaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _buttonController,
      curve: Curves.easeInOut,
    ));

    // Start animations
    _logoController.forward();
    _shimmerController.repeat();
  }

  @override
  void dispose() {
    _logoController.dispose();
    _shimmerController.dispose();
    _buttonController.dispose();
    super.dispose();
  }

  // String _getBrandIcon(String brand) {
  //   switch (brand.toLowerCase()) {
  //     case 'amazon':
  //       return '🛒';
  //     case 'apple':
  //       return '🍎';
  //     case 'netflix':
  //       return '🎬';
  //     case 'spotify':
  //       return '🎵';
  //     case 'starbucks':
  //       return '☕';
  //     case 'google play':
  //       return '📱';
  //     default:
  //       return '🎁';
  //   }
  // }

  // Color _getBrandColor(String brand) {
  //   switch (brand.toLowerCase()) {
  //     case 'amazon':
  //       return const Color(0xFFFF9900);
  //     case 'apple':
  //       return const Color(0xFF007AFF);
  //     case 'netflix':
  //       return const Color(0xFFE50914);
  //     case 'spotify':
  //       return const Color(0xFF1DB954);
  //     case 'starbucks':
  //       return const Color(0xFF00704A);
  //     case 'google play':
  //       return const Color(0xFF01875F);
  //     default:
  //       return const Color(0xFF6366F1);
  //   }
  // }

  // void _copyToClipboard() {
  //   Clipboard.setData(ClipboardData(text: widget.voucherCode ?? ""));
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     SnackBar(
  //       content: const Text('Gift card code copied to clipboard!'),
  //       backgroundColor: const Color(0xFFFF9900),
  //       behavior: SnackBarBehavior.floating,
  //       shape: RoundedRectangleBorder(
  //         borderRadius: BorderRadius.circular(12),
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    final brandColor = const Color(0xFFFF9900);
    final brandIcon = widget.brand?.imageUrl;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              brandColor.withOpacity(0.1),
              const Color(0xFF0A0A0A),
              const Color(0xFF0A0A0A),
            ],
            stops: const [0.0, 0.3, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header with close button
              _buildHeader(),

              // Top Section with Brand Logo and Title
              _buildTopSection(brandColor, brandIcon ?? ""),

              const SizedBox(height: 40),

              // Gift Card Details Card
              Expanded(
                child: _buildGiftCardDetailsCard(brandColor),
              ),

              // Action Buttons
              _buildActionButtons(brandColor),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const Spacer(),
          GestureDetector(
            onTap: () => Navigator.of(context).popUntil((route) => route.isFirst),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.close,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 400.ms)
        .slideY(begin: -0.3, end: 0);
  }

  Widget _buildTopSection(Color brandColor, String brandIcon) {
    return Column(
      children: [
        // Animated Brand Logo
        AnimatedBuilder(
          animation: _logoScaleAnimation,
          builder: (context, child) {
            return Transform.scale(
              scale: _logoScaleAnimation.value,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      brandColor,
                      brandColor.withOpacity(0.8),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: brandColor.withOpacity(0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24.0),
                    child: Image.network(
                      widget.brand?.imageUrl ?? "",
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),
            );
          },
        ),

        const SizedBox(height: 24),

        // Brand Name
        Text(
          widget.brand?.name ?? "",
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        )
            .animate()
            .fadeIn(duration: 600.ms, delay: 400.ms)
            .slideY(begin: 0.3, end: 0),

        const SizedBox(height: 12),

        // Voucher Generated Title
        Text(
          'Voucher Code Generated',
          style: TextStyle(
            fontSize: 18,
            color: Colors.white.withOpacity(0.8),
            fontWeight: FontWeight.w500,
          ),
        )
            .animate()
            .fadeIn(duration: 600.ms, delay: 600.ms)
            .slideY(begin: 0.3, end: 0),
      ],
    );
  }

  Widget _buildGiftCardDetailsCard(Color brandColor) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: brandColor.withOpacity(0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: brandColor.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Voucher Code Label
          // Text(
          //   'Voucher Code',
          //   style: TextStyle(
          //     fontSize: 14,
          //     color: Colors.white.withOpacity(0.7),
          //     fontWeight: FontWeight.w500,
          //   ),
          // ),

          // const SizedBox(height: 16),

          // Voucher Code with Shimmer Effect
          // _buildVoucherCodeSection(brandColor),

          const SizedBox(height: 32),

          // Benefits Section
          _buildBenefitsSection(brandColor),

          const SizedBox(height: 24),

          // Valid Till Section
          _buildValidTillSection(),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 800.ms, delay: 800.ms)
        .slideY(begin: 0.3, end: 0, duration: 800.ms, delay: 800.ms)
        .scale(begin: const Offset(0.95, 0.95), duration: 800.ms, delay: 800.ms);
  }

  Widget _buildVoucherCodeSection(Color brandColor) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Stack(
        children: [
          // Shimmer overlay
          AnimatedBuilder(
            animation: _shimmerAnimation,
            builder: (context, child) {
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: LinearGradient(
                    begin: Alignment(-1.0 + _shimmerAnimation.value, 0.0),
                    end: Alignment(1.0 + _shimmerAnimation.value, 0.0),
                    colors: [
                      Colors.transparent,
                      brandColor.withOpacity(0.1),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.5, 1.0],
                  ),
                ),
              );
            },
          ),

          // Code content
          // Row(
          //   children: [
          //     Expanded(
          //       child: Text(
          //         widget.voucherCode ?? "",
          //         style: TextStyle(
          //           fontSize: 24,
          //           fontWeight: FontWeight.bold,
          //           color: brandColor,
          //           fontFamily: 'monospace',
          //           letterSpacing: 2,
          //         ),
          //       ),
          //     ),
          //
          //     const SizedBox(width: 16),
          //
          //     // Copy button with animation
          //     GestureDetector(
          //       onTapDown: (_) {
          //         setState(() => _isButtonPressed = true);
          //         _buttonController.forward();
          //       },
          //       onTapUp: (_) {
          //         setState(() => _isButtonPressed = false);
          //         _buttonController.reverse();
          //         // _copyToClipboard();
          //       },
          //       onTapCancel: () {
          //         setState(() => _isButtonPressed = false);
          //         _buttonController.reverse();
          //       },
          //       child: AnimatedBuilder(
          //         animation: _buttonScaleAnimation,
          //         builder: (context, child) {
          //           return Transform.scale(
          //             scale: _buttonScaleAnimation.value,
          //             child: Container(
          //               padding: const EdgeInsets.all(12),
          //               decoration: BoxDecoration(
          //                 color: brandColor.withOpacity(0.2),
          //                 borderRadius: BorderRadius.circular(8),
          //                 border: Border.all(
          //                   color: brandColor.withOpacity(0.4),
          //                   width: 1,
          //                 ),
          //               ),
          //               child: Icon(
          //                 Icons.copy,
          //                 color: brandColor,
          //                 size: 20,
          //               ),
          //             ),
          //           );
          //         },
          //       ),
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }

  Widget _buildBenefitsSection(Color brandColor) {
    return Row(
      children: [
        Text(
          'Benefits',
          style: TextStyle(
            fontSize: 16,
            color: Colors.white.withOpacity(0.7),
            fontWeight: FontWeight.w500,
          ),
        ),

        const Spacer(),

        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: brandColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: brandColor.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Text(
            '\$${widget.giftCard?.price ?? "0"} Gift Card',
            style: TextStyle(
              fontSize: 14,
              color: brandColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildValidTillSection() {
    final validDate = DateTime.now().add(const Duration(days: 365));
    final formattedDate = '${_getMonthName(validDate.month)} ${validDate.day}, ${validDate.year}';

    return Row(
      children: [
        Text(
          'Valid Till',
          style: TextStyle(
            fontSize: 16,
            color: Colors.white.withOpacity(0.7),
            fontWeight: FontWeight.w500,
          ),
        ),

        const Spacer(),

        Text(
          widget.model?.data?.expiryDate ?? "",
          style: const TextStyle(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  String _getMonthName(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month - 1];
  }

  Widget _buildActionButtons(Color brandColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          // Go to Site Button
          SizedBox(
            width: double.infinity,
            height: 56,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [brandColor, brandColor.withOpacity(0.8)],
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: brandColor.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () async{

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Opening ${widget.brand?.name} website...'),
                        backgroundColor: brandColor,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    );

                    final Uri url = Uri.parse(widget.model?.data?.voucherLink ?? "");
                    if (await canLaunchUrl(url)) { // Check if the URL can be launched
                    await launchUrl(url, mode: LaunchMode.externalApplication); // Launch the URL
                    } else {
                    throw 'Could not launch $url';
                    }
                  },
                  borderRadius: BorderRadius.circular(16),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'VIEW COUPON',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: Colors.white24,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.arrow_forward,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Back to Store Button
          SizedBox(
            width: double.infinity,
            height: 48,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.white.withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => Navigator.of(context).popUntil((route) => route.isFirst),
                  borderRadius: BorderRadius.circular(12),
                  child: const Center(
                    child: Text(
                      'Back to Store',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: 1000.ms)
        .slideY(begin: 0.3, end: 0, duration: 600.ms, delay: 1000.ms);
  }
}