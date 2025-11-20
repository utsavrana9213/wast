import 'dart:math';

import 'package:centavizers/cubits/gift_card/gift_card_cubit.dart';
import 'package:centavizers/cubits/gift_card/gift_card_states.dart';
import 'package:centavizers/models/gift_card/gift_card_model.dart';
import 'package:centavizers/screens/Rewards/brand_icon.dart';
import 'package:centavizers/screens/Rewards/gift_card_details_screen.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class GiftCardScreen extends StatefulWidget {
  final bool? fromNavigation;
  const GiftCardScreen({required this.fromNavigation,super.key});

  @override
  State<GiftCardScreen> createState() => _GiftCardScreenState();
}

class _GiftCardScreenState extends State<GiftCardScreen> with TickerProviderStateMixin{
  GiftCardModel? giftCardModel;
  late AnimationController _hoverController;
  late AnimationController _shineController;
  bool _isHovered = false;
  int? walletBalance = 0;
  String companyName = "";
  GiftCardCubit? giftCardCubit;


  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      giftCardCubit = context.read<GiftCardCubit>();
      giftCardCubit?.getGiftCards();
    });

    _hoverController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _shineController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    _shineController.repeat();

    getBalance();

    super.initState();
  }

  getBalance() {
    String? balance =  StorageHelper().getWalletBalance();
    print("balance--->$balance");
setState(() {
  walletBalance = int.tryParse(balance ?? "0");

});  }

  @override
  void dispose() {
    _hoverController.dispose();
    _shineController.dispose();
    super.dispose();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A0A),
        title: const Text("Gift Rewards",
            style: TextStyle(
                color: Color(0xFF6366F1),
                fontSize: FontHelper.size_22,
                fontWeight: FontHelper.bold)),
        leading: (widget.fromNavigation ?? false) ?const BackButtonWidget(
          color: Colors.white,
        ) : null,
        actionsPadding: const EdgeInsets.only(right: 6.0),
        actions: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            decoration: BoxDecoration(
                color: const Color(0xFF0A0A0A),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.white70,
                )),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.monetization_on,
                  size: 24,
                  color: Color(0xFF10B981),
                ),
                const SizedBox(width: 8),
                Text(
                  walletBalance.toString(),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                ),
              ],
            )
                .animate()
                .fadeIn(delay: 200.ms, duration: 600.ms)
                .slideX(begin: 1, end: 0, curve: Curves.easeOut),
          ),
        ],
      ),
      body: BlocConsumer<GiftCardCubit, GiftCardState>(
        listener: (context, state){
          if(state is GiftCardSuccessState){
            giftCardModel = state.giftCardModel;
          }
        },
          builder: (context, state){
          return Stack(
            children: [
              Visibility(
                visible: state is GiftCardLoadingState || state is GiftCardErrorState,
                child:  commonBoxShimmer(
                            scrollDirection: Axis.vertical,
                            itemCount: 6,
                            height: 300,
                            gapPadding: const EdgeInsets.all(DimensHelper.dimens_8),
                            baseColor: Colors.grey.shade700,
                            highlightColor: Colors.grey.shade600,
                          ),
              ),
              Visibility(
                visible: state is GiftCardSuccessState,
                  child: _buildUI())
            ],
          );
          }, ),
    );
  }

  Widget _buildUI(){

    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: ListView.builder(
          shrinkWrap:  true,
          itemCount: giftCardModel?.data?.length ?? 0,
          itemBuilder: (BuildContext context, int index){
            final progress = ((walletBalance ?? 0) / (giftCardModel?.data?[index].priceInCoins ?? 0))
                .clamp(0.0, 1.0);
            final canAfford = (walletBalance ?? 0) >= (giftCardModel?.data?[index].priceInCoins ?? 0);

            return GestureDetector(
              onTapDown: (_) => setState(() => _isHovered = true),
              onTapUp: (_) => setState(() => _isHovered = false),
              onTapCancel: () => setState(() => _isHovered = false),
              onTap: () {
                Navigator.of(context).push(
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        GiftCardDetailsScreen(
                          giftCard: giftCardModel?.data?[index],
                          walletBalance: walletBalance ?? 0,
                        ),
                    transitionsBuilder: (context, animation, secondaryAnimation, child) {
                      const begin = Offset(1.0, 0.0);
                      const end = Offset.zero;
                      const curve = Curves.easeInOut;

                      var tween = Tween(begin: begin, end: end)
                          .chain(CurveTween(curve: curve));

                      return SlideTransition(
                        position: animation.drive(tween),
                        child: child,
                      );
                    },
                  ),
                ).then((_){
                  giftCardCubit?.getGiftCards();
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                transform: Matrix4.identity()..scale(_isHovered ? 0.98 : 1.0),
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.only(top: 4.0),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A1A),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Theme.of(context).colorScheme.outline.withOpacity(0.3),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(context).colorScheme.shadow.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    SizedBox(
                      height: 160,
                      child: Row(
                        children: [
                          // Left Side - Gift Card Visual
                          Container(
                            width: 176,
                            decoration:  BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  const Color(0xFF0A0A0A),
                                  const Color(0xFF1A1A1A).withOpacity(0.5),
                                  // Theme.of(context).colorScheme.background,
                                  // Theme.of(context).colorScheme.surface.withOpacity(0.5),
                                  // Theme.of(context).colorScheme.background,
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(16),
                                bottomLeft: Radius.circular(16),
                              ),
                            ),
                            child: Stack(
                              children: [
                                // Animated Background Pattern
                                _buildBackgroundPattern(),

                                // Central Gift Card
                                Center(
                                  child: _buildGiftCard(giftCardModel?.data?[index]),
                                ),

                                // Floating Brand Icons
                                _buildBrandIcons(giftCardModel?.data?[index]),
                              ],
                            ),
                          ),

                          // Right Side - Details
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Title and Description
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '\$${giftCardModel?.data?[index].price} Gift card',
                                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        "${giftCardModel?.data?[index].brands?[0].name}, ${giftCardModel?.data?[index].brands?[1].name}...",
                                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                          color: Colors.grey.shade100,
                                          height: 1.3,
                                        ),
                                      ),
                                    ],
                                  ),

                                  // Coins Section
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Row(
                                          children: [
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'To buy, collect:',
                                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                    color: Colors.grey.shade100,
                                                  ),
                                                ),
                                                Row(
                                                  children: [
                                                    const Icon(
                                                      Icons.monetization_on,
                                                      size: 18,
                                                      color: Color(0xFF10B981),
                                                    ),
                                                    const SizedBox(width: 4),
                                                    Text(
                                                      "${giftCardModel?.data?[index].priceInCoins}",
                                                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                                        fontWeight: FontWeight.bold,
                                                        color: Colors.white,
                                                        fontFamily: GoogleFonts.poppins().fontFamily,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),

                                      // Circular Progress Meter
                                      _buildProgressMeter(progress, canAfford),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 4,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface.withOpacity(0.3),
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(16),
                          bottomRight: Radius.circular(16),
                        ),
                      ),
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: progress,
                        child: Container(
                          decoration: BoxDecoration(
                            color: canAfford
                                ? const Color(0xFF10B981)
                                : const Color(0xFF6366F1),
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(16),
                              bottomRight: Radius.circular(16),
                            ),
                          ),
                        ),
                      ),
                    ).animate().scaleX(
                      duration: 700.ms,
                      curve: Curves.easeOut,
                    ),
                  ],
                ),
              ),
            );
          },),
    );
  }

  Widget _buildBackgroundPattern() {
    return Stack(
      children: [
        Positioned(
          top: 8,
          left: 8,
          child: Container(
            width: 24,
            height: 24,
            decoration: const BoxDecoration(
              color:Color(0xFF0A0A0A),
              shape: BoxShape.circle,
            ),
          ).animate(onPlay: (controller) => controller.repeat())
              .fadeIn(duration: 1000.ms)
              .then()
              .fadeOut(duration: 1000.ms),
        ),
        Positioned(
          bottom: 16,
          right: 12,
          child: Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
          ).animate(delay: 1000.ms, onPlay: (controller) => controller.repeat())
              .fadeIn(duration: 1000.ms)
              .then()
              .fadeOut(duration: 1000.ms),
        ),
        Positioned(
          top: 80,
          left: 4,
          child: Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.tertiary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
          ).animate(delay: 2000.ms, onPlay: (controller) => controller.repeat())
              .fadeIn(duration: 1000.ms)
              .then()
              .fadeOut(duration: 1000.ms),
        ),
      ],
    );
  }

  Widget _buildGiftCard(GiftCards? giftCard) {
    LinearGradient cardGradient;
    if ((giftCard?.price ?? 0) <= 5) {
      cardGradient = const LinearGradient(
        colors: [Color(0xFF22D3EE), Color(0xFF3B82F6)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    } else if ((giftCard?.price ?? 0) <= 10) {
      cardGradient = const LinearGradient(
        colors: [Color(0xFFA855F7), Color(0xFFEC4899)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    } else {
      cardGradient = const LinearGradient(
        colors: [Color(0xFFFBBF24), Color(0xFFF97316)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      width: 112,
      height: 80,
      decoration: BoxDecoration(
        gradient: cardGradient,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Shine effect
          AnimatedBuilder(
            animation: _shineController,
            builder: (context, child) {
              return Positioned(
                left: -50 + (_shineController.value * 200),
                top: 0,
                bottom: 0,
                width: 30,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        Colors.white.withOpacity(0.2),
                        Colors.transparent,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              );
            },
          ),

          // Content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '\$${(giftCard?.price ?? 0)}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        color: Colors.black26,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                ),
                const Text(
                  'GIFT CARD',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),

          // Premium Badge
          if ((giftCard?.price ?? 0) >= 15)
            Positioned(
              top: -8,
              right: -8,
              child: Container(
                width: 24,
                height: 24,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFBBF24), Color(0xFFF59E0B)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: const Center(
                  child: Text(
                    '⭐',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ),
            ),
        ],
      ),
    ).animate()
        .scale(duration: 500.ms, curve: Curves.easeOut)
        .then(delay: 200.ms)
        .animate(
      target: _isHovered ? 1 : 0,
    )
        .scale(
      begin: const Offset(1.0, 1.0),
      end: const Offset(1.1, 1.1),
      duration: 300.ms,
    )
        .rotate(
      begin: 0,
      end: 0.05,
      duration: 300.ms,
    );
  }

  Widget _buildBrandIcons(GiftCards? giftCard) {
    const List<Offset>  offsets = [Offset(12, 12), Offset(136, 10), Offset(8, 120), Offset(120, 120), Offset(4, 68), Offset(148, 68),];
    if((giftCard?.brands?.length ?? 0) <= 6){
      return Stack(
          children: List.generate(giftCard?.brands?.length ?? 0, (index)
      {

         return BrandIcon(brand: giftCard?.brands?[index].name ?? "", size: 30, position: offsets[index],
            delay: const Duration(microseconds: 500), iconImage: giftCard?.brands?[index].imageUrl,);
      },
      ));
    }else{
      return Stack(
          children: List.generate(6 ?? 0, (index)
          {
            return BrandIcon(brand: giftCard?.brands?[index].name ?? "", size: 30, position: offsets[index],
              delay: const Duration(microseconds: 500), iconImage: giftCard?.brands?[index].imageUrl,);
          },
          ));
    }
  }

  Widget _buildProgressMeter(double progress, bool canAfford) {
    return SizedBox(
      width: 48,
      height: 48,
      child: Stack(
        children: [
          // Background circle
          SizedBox(
            width: 48,
            height: 48,
            child: CircularProgressIndicator(
              value: 1.0,
              strokeWidth: 3,
              backgroundColor: Theme.of(context).colorScheme.outline.withOpacity(0.3),
              valueColor: AlwaysStoppedAnimation<Color>(
                Theme.of(context).colorScheme.outline.withOpacity(0.3),
              ),
            ),
          ),
          // Progress circle
          SizedBox(
            width: 48,
            height: 48,
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: 3,
              backgroundColor: Colors.transparent,
              valueColor: AlwaysStoppedAnimation<Color>(
                canAfford
                    ? const Color(0xFF10B981)
                    : const Color(0xFF6366F1),
              ),
              strokeCap: StrokeCap.round,
            ),
          ),
          // Center content
          Center(
            child: canAfford
                ? const Icon(
              Icons.check,
              size: 18,
              color:  Color(0xFF10B981),
            )
                : Text(
              '${(progress * 100).round()}%',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: const Color(0xFF6366F1),
              ),
            ),
          ),
        ],
      ),
    ).animate(delay: 300.ms)
        .scale(duration: 700.ms, curve: Curves.elasticOut);
  }
}
