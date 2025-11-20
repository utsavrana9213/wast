import 'package:flutter/material.dart';
import '../constants/walkthrough_constants.dart';
import '../utils/walkthrough_responsive.dart';

class CentavizerWalkthroughPopup extends StatefulWidget {
  final bool isDarkMode;

  const CentavizerWalkthroughPopup({
    Key? key,
    this.isDarkMode = false,
  }) : super(key: key);

  @override
  State<CentavizerWalkthroughPopup> createState() => _CentavizerWalkthroughPopupState();
}

class _CentavizerWalkthroughPopupState extends State<CentavizerWalkthroughPopup>
    with TickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  
  int _currentPage = 0;
  final List<WalkthroughStepData> _steps = CentavizerWalkthroughSteps.steps;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();

    // Fade in animation for entire modal
    _fadeController = AnimationController(
      duration: WalkthroughConstants.animationMedium,
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );

    // Slide up animation for modal
    _slideController = AnimationController(
      duration: WalkthroughConstants.animationMedium,
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOut,
    ));

    // Start animations
    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _steps.length - 1) {
      _pageController.nextPage(
        duration: WalkthroughConstants.animationMedium,
        curve: Curves.easeInOut,
      );
    } else {
      _closeModal();
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: WalkthroughConstants.animationMedium,
        curve: Curves.easeInOut,
      );
    }
  }

  void _closeModal() {
    _fadeController.reverse();
    _slideController.reverse();
    Future.delayed(WalkthroughConstants.animationMedium, () {
      if (mounted) {
        Navigator.of(context).pop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final responsive = WalkthroughResponsiveHelper(context);
    
    return PopScope(
      canPop: true,
      onPopInvoked: (didPop) {
        if (!didPop) {
          _closeModal();
        }
      },
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Container(
          color: Colors.black.withOpacity(WalkthroughConstants.walkthroughOverlayOpacity),
          child: Center(
            child: SlideTransition(
              position: _slideAnimation,
              child: SafeArea(
                child: Container(
                  margin: EdgeInsets.symmetric(
                    horizontal: responsive.horizontalPadding,
                    vertical: responsive.verticalSpacing,
                  ),
                  constraints: BoxConstraints(
                    maxWidth: responsive.modalMaxWidth,
                    maxHeight: responsive.modalMaxHeight,
                  ),
                  decoration: BoxDecoration(
                    color: widget.isDarkMode
                        ? WalkthroughConstants.darkCardBackground
                        : WalkthroughConstants.lightBackground,
                    borderRadius: BorderRadius.circular(WalkthroughConstants.radiusXL),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 40,
                        spreadRadius: 0,
                        offset: const Offset(0, 20),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildHeader(responsive),
                      Expanded(
                        child: _buildPageView(responsive),
                      ),
                      _buildProgressDots(),
                      _buildNavigationButtons(responsive),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(WalkthroughResponsiveHelper responsive) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        WalkthroughConstants.spacingL,
        WalkthroughConstants.spacingM,
        WalkthroughConstants.spacingS,
        0,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Semantics(
            button: true,
            label: 'Close walkthrough',
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: _closeModal,
                borderRadius: BorderRadius.circular(WalkthroughConstants.radiusRound),
                child: Container(
                  width: WalkthroughConstants.minTouchTarget,
                  height: WalkthroughConstants.minTouchTarget,
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.close_rounded,
                    color: widget.isDarkMode
                        ? WalkthroughConstants.darkTextPrimary
                        : WalkthroughConstants.lightTextPrimary,
                    size: 24,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageView(WalkthroughResponsiveHelper responsive) {
    return PageView.builder(
      controller: _pageController,
      physics: const BouncingScrollPhysics(),
      itemCount: _steps.length,
      onPageChanged: (index) {
        setState(() {
          _currentPage = index;
        });
      },
      itemBuilder: (context, index) {
        return _buildStepContent(_steps[index], responsive);
      },
    );
  }

  Widget _buildStepContent(WalkthroughStepData step, WalkthroughResponsiveHelper responsive) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: responsive.horizontalPadding),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Screen Mockup Image
            _buildMockupImage(step.imagePath, responsive),
            SizedBox(height: responsive.verticalSpacing),

            // Title
            Text(
              step.title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: responsive.screenWidth <= 395 ? 19 : 22,
                fontWeight: FontWeight.bold,
                height: 1.3,
                color: widget.isDarkMode
                    ? WalkthroughConstants.darkTextPrimary
                    : WalkthroughConstants.lightTextPrimary,
              ),
            ),
            SizedBox(height: WalkthroughConstants.spacingM),

            // Description
            Text(
              step.description,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: responsive.screenWidth <= 395 ? 14 : 15,
                height: 1.6,
                color: widget.isDarkMode
                    ? WalkthroughConstants.darkTextSecondary
                    : WalkthroughConstants.lightTextSecondary,
              ),
            ),
            SizedBox(height: WalkthroughConstants.spacingL),
          ],
        ),
      ),
    );
  }

  Widget _buildMockupImage(String imagePath, WalkthroughResponsiveHelper responsive) {
    return Container(
      height: responsive.walkthroughImageHeight,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(WalkthroughConstants.radiusL),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(WalkthroughConstants.radiusL),
        child: Image.asset(
          imagePath,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            // Fallback UI if image not found
            return _buildPlaceholderMockup(responsive);
          },
        ),
      ),
    );
  }

  Widget _buildPlaceholderMockup(WalkthroughResponsiveHelper responsive) {
    final stepEmojis = ['📊', '🔐', '🎯', '🎁'];
    
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            WalkthroughConstants.primaryPurple,
            WalkthroughConstants.secondaryIndigo,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(WalkthroughConstants.radiusL),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              stepEmojis[_currentPage],
              style: const TextStyle(fontSize: 80),
            ),
            SizedBox(height: WalkthroughConstants.spacingM),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(WalkthroughConstants.radiusRound),
              ),
              child: Text(
                'Step ${_currentPage + 1} of ${_steps.length}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressDots() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: WalkthroughConstants.spacingL),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          _steps.length,
          (index) => _buildProgressDot(index),
        ),
      ),
    );
  }

  Widget _buildProgressDot(int index) {
    final isActive = index == _currentPage;
    return AnimatedContainer(
      duration: WalkthroughConstants.animationMedium,
      curve: Curves.easeInOut,
      margin: const EdgeInsets.symmetric(horizontal: WalkthroughConstants.spacingXS),
      width: isActive ? 24 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive
            ? WalkthroughConstants.primaryPurple
            : widget.isDarkMode
                ? WalkthroughConstants.darkTextSecondary.withOpacity(0.3)
                : WalkthroughConstants.lightTextSecondary.withOpacity(0.3),
        borderRadius: BorderRadius.circular(WalkthroughConstants.radiusS),
      ),
    );
  }

  Widget _buildNavigationButtons(WalkthroughResponsiveHelper responsive) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        WalkthroughConstants.spacingL,
        0,
        WalkthroughConstants.spacingL,
        responsive.bottomSafeArea > 0
            ? responsive.bottomSafeArea + WalkthroughConstants.spacingM
            : WalkthroughConstants.spacingXL,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Previous Button
          if (_currentPage > 0)
            _buildButton(
              label: 'Previous',
              onPressed: _previousPage,
              isPrimary: false,
              responsive: responsive,
            )
          else
            const SizedBox(width: WalkthroughConstants.minTouchTarget),

          // Next / Got it Button
          _buildButton(
            label: _currentPage == _steps.length - 1 ? 'Got it 👌' : 'Next',
            onPressed: _nextPage,
            isPrimary: true,
            responsive: responsive,
          ),
        ],
      ),
    );
  }

  Widget _buildButton({
    required String label,
    required VoidCallback onPressed,
    required bool isPrimary,
    required WalkthroughResponsiveHelper responsive,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(WalkthroughConstants.radiusM),
        child: Container(
          constraints: const BoxConstraints(
            minHeight: WalkthroughConstants.minTouchTarget,
            minWidth: WalkthroughConstants.minTouchTarget,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: responsive.screenWidth <= 395 ? 24 : 28,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            color: isPrimary ? WalkthroughConstants.primaryPurple : Colors.transparent,
            border: isPrimary
                ? null
                : Border.all(
                    color: widget.isDarkMode
                        ? WalkthroughConstants.darkBorder
                        : WalkthroughConstants.lightBorder,
                    width: 1.5,
                  ),
            borderRadius: BorderRadius.circular(WalkthroughConstants.radiusM),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isPrimary
                  ? Colors.white
                  : widget.isDarkMode
                      ? WalkthroughConstants.darkTextPrimary
                      : WalkthroughConstants.lightTextPrimary,
              fontSize: responsive.screenWidth <= 395 ? 14 : 15,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
        ),
      ),
    );
  }
}
