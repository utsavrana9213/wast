import 'package:centavizers/cubits/gift_card/gift_card_cubit.dart';
import 'package:centavizers/models/gift_card/gift_card_model.dart';
import 'package:centavizers/screens/Rewards/redeem/redeemed_gift_card_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../cubits/gift_card/gift_card_states.dart';
import '../../models/gift_card/redeem_gift_card.dart';
import '../../utils/globle_export_file.dart';
import 'brand_selection_modal.dart';
import 'floating_branc_icon.dart';

class GiftCardDetailsScreen extends StatefulWidget {
  final GiftCards? giftCard;
  final int walletBalance;

  const GiftCardDetailsScreen(
      {required this.giftCard, required this.walletBalance, super.key});

  @override
  State<GiftCardDetailsScreen> createState() => _GiftCardDetailsScreenState();
}

class _GiftCardDetailsScreenState extends State<GiftCardDetailsScreen>
    with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late AnimationController _parallaxController;
  late AnimationController _heroController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _parallaxAnimation;
  late ScrollController _scrollController;

   RedeemGiftCardModel? redeemGiftCardModel;

  double _scrollOffset = 0.0;
  bool _isButtonPressed = false;

  String brandCode = "";

  @override
  void initState() {
    super.initState();

    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.easeInOut,
    ));

    _parallaxController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _parallaxAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _parallaxController,
      curve: Curves.easeOutCubic,
    ));

    _heroController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    // Start entrance animations
    _parallaxController.forward();
    _heroController.forward();
  }

  void _onScroll() {
    setState(() {
      _scrollOffset = _scrollController.offset;
    });
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _parallaxController.dispose();
    _heroController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Color _getGradientColor() {
    switch (widget.giftCard?.price) {
      case 5:
        return const Color(0xFF10B981);
      case 10:
        return const Color(0xFF3B82F6);
      case 15:
        return const Color(0xFF8B5CF6);
      default:
        return const Color(0xFF6366F1);
    }
  }

  void _handleRedeem() async {
    // Button press animation
    setState(() => _isButtonPressed = true);
    await _scaleController.forward();
    await Future.delayed(const Duration(milliseconds: 100));
    await _scaleController.reverse();
    setState(() => _isButtonPressed = false);

    final selectedBrand = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      transitionAnimationController: AnimationController(
        duration: const Duration(milliseconds: 400),
        vsync: this,
      ),
      builder: (context) => BrandSelectionModal(
        brands: widget.giftCard?.brands ?? [],
      ),
    );

    if (selectedBrand != null && mounted) {
      brandCode = selectedBrand;
      context
          .read<GiftCardCubit>()
          .redeemAGiftCard(widget.giftCard?.iId ?? "", selectedBrand);
    }
  }

  @override
  Widget build(BuildContext context) {
    final canAfford =
        widget.walletBalance >= (widget.giftCard?.priceInCoins?.toInt() ?? 0);
    return Scaffold(
        backgroundColor: const Color(0xFF0A0A0A),
        body: BlocConsumer<GiftCardCubit, GiftCardState>(
            listener: (context, state) async {
          if (state is RedeemGiftCardSuccessState) {
            redeemGiftCardModel = state.model;

            Navigator.of(context).push(
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) =>
                    RedeemedGiftCardScreen(
                      giftCard: widget.giftCard,
                      selectedBrand: brandCode,
                      brand: widget.giftCard?.brands!
                          .firstWhere((element) => element.brandCode == brandCode),
                      model: state.model,
                      voucherCode: "",
                    ),
                transitionDuration: const Duration(milliseconds: 600),
                transitionsBuilder:
                    (context, animation, secondaryAnimation, child) {
                  // Combined slide and fade transition
                  const begin = Offset(1.0, 0.0);
                  const end = Offset.zero;

                  final slideAnimation =
                  Tween(begin: begin, end: end).animate(CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutCubic,
                  ));

                  final fadeAnimation =
                  Tween(begin: 0.0, end: 1.0).animate(CurvedAnimation(
                    parent: animation,
                    curve: const Interval(0.3, 1.0, curve: Curves.easeIn),
                  ));

                  final scaleAnimation =
                  Tween(begin: 0.95, end: 1.0).animate(CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutBack,
                  ));

                  return SlideTransition(
                    position: slideAnimation,
                    child: FadeTransition(
                      opacity: fadeAnimation,
                      child: ScaleTransition(
                        scale: scaleAnimation,
                        child: child,
                      ),
                    ),
                  );
                },
              ),
            );

          }else if(state is GetVoucherCodeState){

          }
        }, builder: (context, state) {
          return Stack(
            children: [

              CustomScrollView(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(),
                slivers: [
                  // Parallax App Bar
                  SliverAppBar(
                    expandedHeight: 300,
                    floating: false,
                    pinned: true,
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    flexibleSpace: FlexibleSpaceBar(
                      background: _buildParallaxBanner(),
                    ),
                    leading: Hero(
                      tag: 'back_button',
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(
                            Icons.arrow_back_ios_new,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Content
                  SliverToBoxAdapter(
                      child: Padding(
                    padding: const EdgeInsets.only(bottom: 200.0),
                    child: AnimatedBuilder(
                      animation: _parallaxAnimation,
                      builder: (context, child) {
                        return Transform.translate(
                          offset: Offset(0, _scrollOffset * 0.3),
                          // Parallax effect
                          child: Column(
                            children: [
                              // Title with Hero animation
                              // Hero(
                              // tag: 'gift_card_title_${widget.giftCard?.price}',
                              // child:
                              const SizedBox(height: 24),
                              Material(
                                color: Colors.transparent,
                                child: _buildTitle(),
                                // ),
                              ),
                              const SizedBox(height: 24),

                              // Floating Brand Icons
                              FloatingBrandIcons(
                                brands: widget.giftCard?.brands ?? [],
                              ),
                              const SizedBox(height: 24),

                              // Description Section with staggered animation
                              _buildAnimatedSection(
                                  _buildDescriptionSection(), 0),
                              const SizedBox(height: 24),

                              // How to Claim Section
                              _buildAnimatedSection(
                                  _buildHowToClaimSection(), 200),
                              const SizedBox(height: 32),

                              // Redeem Button with enhanced effects
                              _buildEnhancedRedeemButton(canAfford),
                              const SizedBox(height: 200),
                            ],
                          ),
                        );
                      },
                    ),
                  )),
                ],
              ),
              Visibility(
                  visible: state is GiftCardLoadingState,
                  child: const Center(
                    child:  CircularProgressIndicator(
                      color: Colors.white,
                    ),
                  )),
            ],
          );
        }));
  }

  Widget _buildParallaxBanner() {
    return AnimatedBuilder(
      animation: _parallaxAnimation,
      builder: (context, child) {
        final parallaxOffset = _scrollOffset * 0.5;

        return Transform.translate(
          offset: Offset(0, parallaxOffset),
          child: Hero(
            tag: 'gift_card_banner_${widget.giftCard?.price}',
            child: Container(
              height: 350,
              width: double.infinity,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
                child: Stack(
                  children: [
                    // Background - Custom banner or gradient fallback
                    Positioned.fill(
                      child:
                          // widget.giftCard.customBanner != null
                          //     ?
                          _buildCustomBanner(),
                      // : _buildDefaultBanner(),
                    ),

                    // Animated overlay gradient
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.2),
                            Colors.black.withOpacity(0.7),
                          ],
                          stops: const [0.0, 0.5, 1.0],
                        ),
                      ),
                    ),

                    // Floating gift card image with Hero animation
                    Center(
                      child:
                          // Hero(
                          //   tag: 'gift_card_image_${widget.giftCard?.price}',
                          // child:
                          AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        padding: const EdgeInsets.all(20),
                        child: Image.network(
                          widget.giftCard?.image ?? "",
                          height: 160,
                          fit: BoxFit.contain,
                        ),
                        // )
                      )
                              .animate(
                                  onPlay: (controller) =>
                                      controller.repeat(reverse: true))
                              .moveY(
                                begin: -5,
                                end: 5,
                                duration: 3000.ms,
                                curve: Curves.easeInOut,
                              ),
                    ),

                    // Premium badge with entrance animation
                    if ((widget.giftCard?.price ?? 0) >= 10)
                      Positioned(
                        top: 60,
                        right: 24,
                        child: AnimatedOpacity(
                          duration: const Duration(milliseconds: 600),
                          opacity: _parallaxAnimation.value,
                          child: AnimatedScale(
                            duration: const Duration(milliseconds: 400),
                            scale: _parallaxAnimation.value,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFFFFD700),
                                    Color(0xFFFFA500)
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.3),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: const Text(
                                'PREMIUM',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                    // Brand info at bottom with slide-up animation
                    Positioned(
                      bottom: 24,
                      left: 24,
                      right: 24,
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 800),
                        opacity: _parallaxAnimation.value,
                        child: AnimatedSlide(
                          duration: const Duration(milliseconds: 800),
                          offset: Offset(0, 1 - _parallaxAnimation.value),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '\$${widget.giftCard?.price}',
                                style: const TextStyle(
                                  fontSize: 36,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  shadows: [
                                    Shadow(
                                      color: Colors.black54,
                                      offset: Offset(0, 2),
                                      blurRadius: 8,
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                'Digital Gift Card',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.white.withOpacity(0.9),
                                  shadows: const [
                                    Shadow(
                                      color: Colors.black54,
                                      offset: Offset(0, 1),
                                      blurRadius: 4,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Animated sparkle effects
                    ...List.generate(3, (index) {
                      return Positioned(
                        top: 40 + (index * 60),
                        right: 20 + (index * 40),
                        child: AnimatedOpacity(
                          duration: Duration(milliseconds: 600 + (index * 200)),
                          opacity: _parallaxAnimation.value,
                          child: Icon(
                            index % 2 == 0 ? Icons.auto_awesome : Icons.star,
                            color: Colors.white.withOpacity(0.6),
                            size: 20 + (index * 4),
                          )
                              .animate(
                                  onPlay: (controller) => controller.repeat())
                              .scale(
                                duration: Duration(
                                    milliseconds: 2000 + (index * 500)),
                                begin: const Offset(1.0, 1.0),
                                end: const Offset(1.3, 1.3),
                              )
                              .then()
                              .scale(
                                duration: Duration(
                                    milliseconds: 2000 + (index * 500)),
                                begin: const Offset(1.3, 1.3),
                                end: const Offset(1.0, 1.0),
                              ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAnimatedSection(Widget child, int delayMs) {
    return AnimatedBuilder(
      animation: _parallaxAnimation,
      builder: (context, _) {
        return AnimatedOpacity(
          duration: const Duration(milliseconds: 600),
          opacity: _parallaxAnimation.value,
          child: AnimatedSlide(
            duration: Duration(milliseconds: 600 + delayMs),
            offset: Offset(0, (1 - _parallaxAnimation.value) * 0.3),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: child,
            ),
          ),
        );
      },
    );
  }

  Widget _buildCustomBanner() {
    return Stack(
      fit: StackFit.expand,
      children: [
        _buildDefaultBanner(),

        // Additional pattern overlay for depth
        CustomPaint(
          painter: _BannerPatternPainter(),
        ),
      ],
    );
  }

  Widget _buildDefaultBanner() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            _getGradientColor(),
            _getGradientColor().withOpacity(0.8),
            _getGradientColor().withOpacity(0.6),
          ],
        ),
      ),
      child: CustomPaint(
        painter: _BannerPatternPainter(),
      ),
    );
  }

  Widget _buildTitle() {
    return Column(
      children: [
        Text(
          '\$${widget.giftCard?.price} Digital Gift Card',
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          textAlign: TextAlign.center,
        )
            .animate()
            .fadeIn(duration: 600.ms, delay: 200.ms)
            .slideY(begin: 0.3, end: 0),
        const SizedBox(height: 8),
        Text(
          'Redeem at your favorite brands',
          style: TextStyle(
            fontSize: 16,
            color: Colors.white.withOpacity(0.7),
          ),
          textAlign: TextAlign.center,
        )
            .animate()
            .fadeIn(duration: 600.ms, delay: 400.ms)
            .slideY(begin: 0.3, end: 0),
      ],
    );
  }

  String getCompanies() {
    String companies = "";
    for (Brands brand in widget.giftCard?.brands ?? []) {
      companies += ", ${brand.name}";
    }
    return companies;
  }

  Widget _buildDescriptionSection() {
    String? companies = "";
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF10B981).withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.card_giftcard,
              color: Color(0xFF10B981),
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'About This Gift Card',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'This digital gift card can be redeemed at over 100+ popular brands including ${getCompanies()}. Perfect for treating yourself or gifting to someone special.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.7),
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: 600.ms)
        .slideY(begin: 0.3, end: 0);
  }

  Widget _buildHowToClaimSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'How to Redeem',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          ..._buildSteps(),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: 800.ms)
        .slideY(begin: 0.3, end: 0);
  }

  List<Widget> _buildSteps() {
    final steps = [
      'Click the "Redeem Now" button below',
      'Choose your preferred brand from the list',
      'Receive your gift card code instantly',
    ];

    return steps.asMap().entries.map((entry) {
      final index = entry.key;
      final step = entry.value;

      return Padding(
        padding: EdgeInsets.only(bottom: index < steps.length - 1 ? 12 : 0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: const BoxDecoration(
                color: Color(0xFF10B981),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                step,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white.withOpacity(0.7),
                ),
              ),
            ),
          ],
        ),
      );
    }).toList();
  }

  Widget _buildEnhancedRedeemButton(bool canAfford) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: GestureDetector(
        onTapDown: (_) {
          setState(() => _isButtonPressed = true);
          _scaleController.forward();
        },
        onTap: () {
          setState(() => _isButtonPressed = false);
          _scaleController.reverse();
          if (canAfford) _handleRedeem();
        },
        onTapCancel: () {
          setState(() => _isButtonPressed = false);
          _scaleController.reverse();
        },
        child: AnimatedBuilder(
          animation: _scaleAnimation,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimation.value,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: double.infinity,
                height: 64,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: canAfford
                        ? [
                            const Color(0xFF10B981),
                            const Color(0xFF059669),
                            const Color(0xFF047857),
                          ]
                        : [
                            Colors.grey.shade600,
                            Colors.grey.shade700,
                            Colors.grey.shade800,
                          ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: canAfford
                          ? const Color(0xFF10B981).withOpacity(0.4)
                          : Colors.black.withOpacity(0.2),
                      blurRadius: _isButtonPressed ? 8 : 16,
                      offset: Offset(0, _isButtonPressed ? 2 : 8),
                      spreadRadius: _isButtonPressed ? -2 : 0,
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: canAfford ? _handleRedeem : null,
                    borderRadius: BorderRadius.circular(20),
                    splashColor: Colors.white.withOpacity(0.2),
                    highlightColor: Colors.white.withOpacity(0.1),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.2),
                          width: 1,
                        ),
                      ),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (canAfford) ...[
                              const Icon(
                                Icons.card_giftcard,
                                color: Colors.white,
                                size: 24,
                              ),
                              const SizedBox(width: 12),
                            ],
                            Text(
                              canAfford ? 'Redeem Now' : 'Not Enough Coins',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                              ),
                            ),
                            if (canAfford) ...[
                              const SizedBox(width: 8),
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                child: const Icon(
                                  Icons.arrow_forward,
                                  color: Colors.white,
                                  size: 20,
                                )
                                    .animate(
                                        onPlay: (controller) =>
                                            controller.repeat())
                                    .moveX(
                                      begin: 0,
                                      end: 4,
                                      duration: 1500.ms,
                                      curve: Curves.easeInOut,
                                    )
                                    .then()
                                    .moveX(
                                      begin: 4,
                                      end: 0,
                                      duration: 1500.ms,
                                      curve: Curves.easeInOut,
                                    ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: 1200.ms)
        .slideY(begin: 0.3, end: 0, duration: 600.ms, delay: 1200.ms)
        .shimmer(
          duration: 2000.ms,
          delay: 2000.ms,
          color: Colors.white.withOpacity(0.3),
        );
  }
}

class _BannerPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.05)
      ..style = PaintingStyle.fill;

    // Draw subtle decorative circles for texture
    canvas.drawCircle(
      Offset(size.width * 0.15, size.height * 0.25),
      25,
      paint,
    );
    canvas.drawCircle(
      Offset(size.width * 0.85, size.height * 0.75),
      20,
      paint,
    );
    canvas.drawCircle(
      Offset(size.width * 0.1, size.height * 0.85),
      15,
      paint,
    );
    canvas.drawCircle(
      Offset(size.width * 0.9, size.height * 0.15),
      18,
      paint,
    );

    // Draw geometric lines for modern pattern
    final linePaint = Paint()
      ..color = Colors.white.withOpacity(0.03)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(0, size.height * 0.3),
      Offset(size.width * 0.4, size.height * 0.1),
      linePaint,
    );
    canvas.drawLine(
      Offset(size.width * 0.6, size.height * 0.9),
      Offset(size.width, size.height * 0.7),
      linePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
