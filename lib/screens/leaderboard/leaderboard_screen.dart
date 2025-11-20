import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../cubits/leaderboard/leaderboard_cubit.dart';
import '../../helpers/color_helper.dart';
import '../../helpers/dimens_helper.dart';
import '../../helpers/font_helper.dart';
import '../../models/leaderboard/leaderboard_model.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  int _currentPhase = 0;
  bool _isBannerVisible = false;
  Timer? _phase1Timer;
  Timer? _phase2Timer;
  Timer? _phase3Timer;
  Timer? _bannerAutoHideTimer;
  DateTime _lastSyncTime = DateTime.now();
  final RefreshController _refreshController = RefreshController(initialRefresh: false);

  @override
  void initState() {
    super.initState();
    context.read<LeaderboardCubit>().fetch();
    _startBannerTimers();
  }

  void _startBannerTimers() {
    _cancelAllTimers();
    _phase1Timer = Timer(const Duration(seconds: 10), () {
      if (!mounted) return;
      setState(() { _currentPhase = 1; _isBannerVisible = true; });
      _startAutoHideTimer();
    });
    _phase2Timer = Timer(const Duration(seconds: 20), () {
      if (!mounted) return;
      setState(() { _currentPhase = 2; _isBannerVisible = true; });
      _startAutoHideTimer();
    });
    _phase3Timer = Timer(const Duration(seconds: 30), () {
      if (!mounted) return;
      setState(() { _currentPhase = 3; _isBannerVisible = true; });
    });
  }

  void _startAutoHideTimer() {
    _bannerAutoHideTimer?.cancel();
    if (_currentPhase == 3) return;
    _bannerAutoHideTimer = Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      if (_currentPhase != 3) setState(() => _isBannerVisible = false);
    });
  }

  void _resetBannerTimers() {
    _cancelAllTimers();
    _currentPhase = 0;
    _isBannerVisible = false;
    _startBannerTimers();
  }

  void _cancelAllTimers() {
    _phase1Timer?.cancel();
    _phase2Timer?.cancel();
    _phase3Timer?.cancel();
    _bannerAutoHideTimer?.cancel();
  }

  Future<void> _onRefresh() async {
    _resetBannerTimers();
    _lastSyncTime = DateTime.now();
    await context.read<LeaderboardCubit>().refresh();
    if (!mounted) return;
    setState(() { _isBannerVisible = false; });
    _refreshController.refreshCompleted();
  }

  @override
  void dispose() {
    _cancelAllTimers();
    _refreshController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LeaderboardCubit, LeaderboardState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: ColorHelper.grey100,
          appBar: AppBar(
            backgroundColor: ColorHelper.whiteColor,
            elevation: 0.5,
            title: Text('Leaderboard', style: TextStyle(
              fontSize: FontHelper.size_20,
              fontWeight: FontHelper.medium2,
              color: ColorHelper.primaryColor,
            )),
            centerTitle: true,
          ),
          body: SmartRefresher(
            controller: _refreshController,
            enablePullDown: true,
            onRefresh: _onRefresh,
            header: const ClassicHeader(),
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(DimensHelper.dimens_16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_isBannerVisible) _AnimatedBanner(phase: _currentPhase, lastSync: _lastSyncTime, onDismiss: () => setState(() => _isBannerVisible = false)),
                    const SizedBox(height: DimensHelper.dimens_16),
                    // Removed center "LEADERBOARD" banner/header per request
                    _MetricTabs(
                      selected: context.read<LeaderboardCubit>().metric,
                      onChanged: (m) => context.read<LeaderboardCubit>().setMetric(m),
                    ),
                    const SizedBox(height: DimensHelper.dimens_24),
                    if (state is LeaderboardLoading) const Center(child: CircularProgressIndicator()),
                    if (state is LeaderboardError) Center(child: Text(state.message)),
                    if (state is LeaderboardLoaded) ...[
                      const _SectionHeading(title: 'Power rankings'),
                      const SizedBox(height: DimensHelper.dimens_8),
                      _PowerRankingsView(model: state.model, metric: state.metric),
                      const SizedBox(height: DimensHelper.dimens_24),
                      const _SectionHeading(title: 'Other competitors'),
                      const SizedBox(height: DimensHelper.dimens_8),
                      _OthersView(model: state.model, metric: state.metric),
                      const SizedBox(height: DimensHelper.dimens_24),
                      const _SectionHeading(title: 'Your performance'),
                      const SizedBox(height: DimensHelper.dimens_8),
                      _YourPerformanceTiles(perf: state.model.data.yourPerformance),
                      const SizedBox(height: DimensHelper.dimens_24),
                      const _SectionHeading(title: 'Your Weekly Progress'),
                      const SizedBox(height: DimensHelper.dimens_8),
                      _WeeklyProgressCard(
                        progress: () {
                          switch (state.metric) {
                            case LeaderboardMetric.steps:
                              return state.model.data.weeklyProgress.steps;
                            case LeaderboardMetric.distance:
                              return state.model.data.weeklyProgress.distance;
                            case LeaderboardMetric.calories:
                              return state.model.data.weeklyProgress.calories;
                          }
                        }(),
                        metric: state.metric,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _AnimatedBanner extends StatefulWidget {
  final int phase;
  final DateTime lastSync;
  final VoidCallback onDismiss;
  const _AnimatedBanner({required this.phase, required this.lastSync, required this.onDismiss});

  @override
  State<_AnimatedBanner> createState() => _AnimatedBannerState();
}

class _AnimatedBannerState extends State<_AnimatedBanner> with TickerProviderStateMixin {
  late final AnimationController _slideCtrl;
  late final Animation<Offset> _slide;
  late final AnimationController _iconScaleCtrl;
  late final Animation<double> _iconScale;
  late final AnimationController _fadeCtrl;
  late final Animation<double> _fade;
  late final AnimationController _shadowCtrl;
  late final Animation<double> _shadowBlur;

  @override
  void initState() {
    super.initState();
    _slideCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _slide = Tween<Offset>(begin: const Offset(-1, 0), end: Offset.zero).animate(CurvedAnimation(parent: _slideCtrl, curve: Curves.easeOut));
    _iconScaleCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 600))..repeat(reverse: true);
    _iconScale = Tween<double>(begin: 1.0, end: 1.2).animate(CurvedAnimation(parent: _iconScaleCtrl, curve: Curves.easeInOut));
    _fadeCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 300))..forward();
    _fade = CurvedAnimation(parent: _fadeCtrl, curve: const Interval(0.2, 1.0, curve: Curves.easeOut));
    _shadowCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 800))..repeat(reverse: true);
    _shadowBlur = Tween<double>(begin: 8, end: 16).animate(CurvedAnimation(parent: _shadowCtrl, curve: Curves.easeInOut));
    _slideCtrl.forward();
  }

  @override
  void dispose() {
    _slideCtrl.dispose();
    _iconScaleCtrl.dispose();
    _fadeCtrl.dispose();
    _shadowCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isOrange = widget.phase == 3;
    final gradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: isOrange ? const [Color(0xFFF97316), Color(0xFFC2410C)] : const [Color(0xFF3B82F6), Color(0xFF1E40AF)],
    );
    final minutes = DateTime.now().difference(widget.lastSync).inMinutes;
    final subtitle = minutes <= 0 ? 'Last synced just now' : 'Last synced $minutes minutes ago';

    return SlideTransition(
      position: _slide,
      child: AnimatedBuilder(
        animation: _shadowBlur,
        builder: (context, _) {
          return Container(
            height: 72,
            decoration: BoxDecoration(
              gradient: gradient,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), offset: const Offset(0, 4), blurRadius: _shadowBlur.value)],
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                ScaleTransition(
                  scale: _iconScale,
                  child: Icon(isOrange ? Icons.warning_rounded : Icons.notifications_active_rounded, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FadeTransition(
                    opacity: _fade,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Pull Down to Re-Sync Your Stats',
                            style: GoogleFonts.beVietnamPro(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 2),
                        Text(subtitle, style: GoogleFonts.amiko(color: Colors.white.withOpacity(0.85), fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                InkWell(onTap: widget.onDismiss, child: const Icon(Icons.close, color: Colors.white, size: 20)),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _AnimatedHeader extends StatefulWidget {
  const _AnimatedHeader();
  @override
  State<_AnimatedHeader> createState() => _AnimatedHeaderState();
}

class _AnimatedHeaderState extends State<_AnimatedHeader> with TickerProviderStateMixin {
  late final List<AnimationController> _iconCtrls;
  late final List<Animation<double>> _iconOpacities;
  late final List<Animation<Offset>> _iconSlides;
  final _delays = const [0, 80, 160, 240, 320, 400, 480, 560];
  final _icons = const [
    Icons.local_fire_department_rounded,
    Icons.fitness_center_rounded,
    Icons.directions_walk_rounded,
    Icons.favorite_rounded,
    Icons.emoji_events_rounded,
    Icons.bolt_rounded,
    Icons.track_changes_rounded,
    Icons.military_tech_rounded,
  ];

  @override
  void initState() {
    super.initState();
    _iconCtrls = List.generate(_icons.length, (i) => AnimationController(vsync: this, duration: const Duration(milliseconds: 400)));
    _iconOpacities = _iconCtrls
        .map((c) => CurvedAnimation(parent: c, curve: Curves.easeOutBack))
        .toList();
    _iconSlides = _iconCtrls
        .map((c) => Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(CurvedAnimation(parent: c, curve: Curves.easeOutBack)))
        .toList();

    for (int i = 0; i < _iconCtrls.length; i++) {
      Future.delayed(Duration(milliseconds: _delays[i]), () {
        if (mounted) _iconCtrls[i].forward();
      });
    }
  }

  @override
  void dispose() {
    for (final c in _iconCtrls) { c.dispose(); }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24),
      decoration: BoxDecoration(
        color: ColorHelper.whiteColor,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), offset: const Offset(0, 2), blurRadius: 8)],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(_icons.length, (i) {
              return SlideTransition(
                position: _iconSlides[i],
                child: FadeTransition(
                  opacity: _iconOpacities[i],
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: ColorHelper.grey50,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(_icons[i], size: 18, color: ColorHelper.primaryColor),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 16),
          Text('LEADERBOARD', style: GoogleFonts.beVietnamPro(color: ColorHelper.primaryColor, fontSize: 32, fontWeight: FontWeight.w700, letterSpacing: 2)),
          const SizedBox(height: 8),
          Text('Compete with friends and climb the ranks!', style: GoogleFonts.amiko(color: ColorHelper.greyColor, fontSize: 14)),
        ],
      ),
    );
  }
}

class _MetricTabs extends StatelessWidget {
  final LeaderboardMetric selected;
  final ValueChanged<LeaderboardMetric> onChanged;
  const _MetricTabs({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    Widget tab(LeaderboardMetric m, String label, String emoji) {
      final bool isSel = selected == m;
      return _ShinyPill(
        isSelected: isSel,
        label: '$emoji  $label',
        onTap: () => onChanged(m),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        const double tabW = 118;
        const double gap = 8;
        final double totalW = tabW * 3 + gap * 2;
        final double leftPad = (constraints.maxWidth - totalW) / 2;
        final int index = selected.index;
        final double left = leftPad + index * (tabW + gap);
        return Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              left: left,
              top: 0,
              width: tabW,
              height: 44,
              child: IgnorePointer(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: ColorHelper.secondaryColor.withOpacity(0.35)),
                  ),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                tab(LeaderboardMetric.steps, 'Steps', '👣'),
                const SizedBox(width: gap),
                tab(LeaderboardMetric.distance, 'Distance', '🏃'),
                const SizedBox(width: gap),
                tab(LeaderboardMetric.calories, 'Calories', '🔥'),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _ShinyPill extends StatefulWidget {
  final bool isSelected;
  final String label;
  final VoidCallback onTap;
  const _ShinyPill({required this.isSelected, required this.label, required this.onTap});

  @override
  State<_ShinyPill> createState() => _ShinyPillState();
}

class _ShinyPillState extends State<_ShinyPill> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final base = Container(
      width: 118,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: widget.isSelected ? ColorHelper.secondaryColor : Colors.transparent,
        borderRadius: BorderRadius.circular(24),
        border: widget.isSelected ? null : Border.all(color: ColorHelper.grey200),
        boxShadow: widget.isSelected
            ? [
                BoxShadow(color: const Color(0xFFE8B621).withOpacity(0.35), blurRadius: 20, spreadRadius: 1, offset: const Offset(0, 6)),
              ]
            : null,
      ),
      child: Text(
        widget.label,
        style: GoogleFonts.beVietnamPro(
          color: widget.isSelected ? ColorHelper.primaryColor : ColorHelper.greyColor,
          fontSize: 16,
          fontWeight: widget.isSelected ? FontWeight.w700 : FontWeight.w400,
        ),
      ),
    );

    if (!widget.isSelected) {
      return InkWell(borderRadius: BorderRadius.circular(24), onTap: widget.onTap, child: base);
    }

    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: widget.onTap,
      child: Stack(
        alignment: Alignment.center,
        children: [
          base,
          AnimatedBuilder(
            animation: _ctrl,
            builder: (context, _) {
              final dx = ( _ctrl.value * 2 - 1 ) * 140; // sweep across
              return ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Transform.translate(
                  offset: Offset(dx, 0),
                  child: Container(
                    width: 60,
                    height: 44,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          Colors.white.withOpacity(0.0),
                          Colors.white.withOpacity(0.35),
                          Colors.white.withOpacity(0.0),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _PowerRankingsView extends StatelessWidget {
  final LeaderboardModel model;
  final LeaderboardMetric metric;
  const _PowerRankingsView({required this.model, required this.metric});

  @override
  Widget build(BuildContext context) {
    List<PowerEntry> list;
    switch (metric) {
      case LeaderboardMetric.steps:
        list = model.data.powerRankings.steps;
        break;
      case LeaderboardMetric.distance:
        list = model.data.powerRankings.distance;
        break;
      case LeaderboardMetric.calories:
        list = model.data.powerRankings.calories;
        break;
    }
    list = List<PowerEntry>.from(list)..sort((a, b) => a.rank.compareTo(b.rank));
    if (list.length < 3) {
      return const SizedBox();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _PodiumCard(entry: list[0], position: 1, metric: metric),
        const SizedBox(height: DimensHelper.dimens_16),
        _PodiumCard(entry: list[1], position: 2, metric: metric),
        const SizedBox(height: DimensHelper.dimens_16),
        _PodiumCard(entry: list[2], position: 3, metric: metric),
      ],
    );
  }
}

class _PodiumCard extends StatelessWidget {
  final PowerEntry entry;
  final int position;
  final LeaderboardMetric metric;
  const _PodiumCard({required this.entry, required this.position, required this.metric});

  @override
  Widget build(BuildContext context) {
    String value;
    switch (metric) {
      case LeaderboardMetric.steps:
        value = '${entry.steps ?? 0} steps';
        break;
      case LeaderboardMetric.distance:
        value = '${(entry.distance ?? 0).toStringAsFixed(2)} km';
        break;
      case LeaderboardMetric.calories:
        value = '${entry.calories ?? 0} cal';
        break;
    }
    final glow = position == 1
        ? const Color(0xFFE8B621)
        : position == 2
            ? const Color(0xFFC0C0C0)
            : const Color(0xFFCD7F32);
    return GestureDetector(
      onTapDown: (_) {},
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
          child: Container(
      width: double.infinity,
      padding: const EdgeInsets.all(DimensHelper.dimens_16),
      decoration: BoxDecoration(
        gradient: position == 1
            ? const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFFFFD700), Color(0xFFFFA500)])
            : position == 2
                ? const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFFE8E8E8), Color(0xFF9E9E9E)])
                : const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFFCD7F32), Color(0xFF8B4513)]),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: glow.withOpacity(0.32), offset: const Offset(0, 10), blurRadius: 28, spreadRadius: 1),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _GradientRingAvatar(
            diameter: position == 1 ? 80 : 64,
            shortName: entry.shortName,
            gradient: position == 1
                ? const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFFFFD700), Color(0xFFFFA500)])
                : position == 2
                    ? const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFFE8E8E8), Color(0xFF9E9E9E)])
                    : const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFFCD7F32), Color(0xFF8B4513)]),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.beVietnamPro(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white),
                ),
                const SizedBox(height: 6),
                Text(
                  value,
                  style: GoogleFonts.beVietnamPro(color: Colors.white.withOpacity(0.95), fontSize: 20, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
            child: Text('$position', style: GoogleFonts.beVietnamPro(color: ColorHelper.primaryColor, fontSize: 14, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    ),
        ),
      ),
    );
  }
}

class _GradientRingAvatar extends StatelessWidget {
  final double diameter;
  final String shortName;
  final Gradient gradient;
  const _GradientRingAvatar({required this.diameter, required this.shortName, required this.gradient});

  @override
  Widget build(BuildContext context) {
    const double ring = 4;
    return Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: gradient,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.10), blurRadius: 12, offset: const Offset(0, 6))],
      ),
      padding: const EdgeInsets.all(ring),
      child: Container(
        decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
        alignment: Alignment.center,
        child: Text(shortName, style: GoogleFonts.beVietnamPro(fontSize: 18, fontWeight: FontWeight.w700, color: ColorHelper.primaryColor)),
      ),
    );
  }
}

class _OthersView extends StatelessWidget {
  final LeaderboardModel model;
  final LeaderboardMetric metric;
  const _OthersView({required this.model, required this.metric});

  @override
  Widget build(BuildContext context) {
    List<OtherEntry> list;
    switch (metric) {
      case LeaderboardMetric.steps:
        list = model.data.otherCompetitors.steps;
        break;
      case LeaderboardMetric.distance:
        list = model.data.otherCompetitors.distance;
        break;
      case LeaderboardMetric.calories:
        list = model.data.otherCompetitors.calories;
        break;
    }
    list = List<OtherEntry>.from(list)..sort((a, b) => a.rank.compareTo(b.rank));

    IconData arrow(String t) => t == 'up'
        ? Icons.arrow_upward_rounded
        : t == 'down'
            ? Icons.arrow_downward_rounded
            : Icons.remove_rounded;

    String unitValue(OtherEntry e) {
      switch (metric) {
        case LeaderboardMetric.steps:
          return '${e.steps ?? 0} steps';
        case LeaderboardMetric.distance:
          return '${(e.distance ?? 0).toStringAsFixed(2)} km';
        case LeaderboardMetric.calories:
          return '${e.calories ?? 0} cal';
      }
    }

    String deltaUnit(OtherEntry e) {
      switch (metric) {
        case LeaderboardMetric.steps:
          return '${e.percentageValue.toStringAsFixed(0)} steps';
        case LeaderboardMetric.distance:
          return '${e.percentageValue.toStringAsFixed(2)} km';
        case LeaderboardMetric.calories:
          return '${e.percentageValue.toStringAsFixed(0)} cal';
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: list.asMap().entries.map((entry) {
        final idx = entry.key;
        final e = entry.value;
        final isYou = e.me;
        final a = arrow(e.percentageType);
        final arrowColor = e.percentageType == 'up'
            ? ColorHelper.greenColor
            : e.percentageType == 'down'
                ? ColorHelper.redColor
                : ColorHelper.greyColor;
        return TweenAnimationBuilder<double>(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOut,
          tween: Tween(begin: 0, end: 1),
          builder: (context, t, child) => Transform.translate(
            offset: Offset(0, (1 - t) * 10),
            child: Opacity(opacity: t, child: child),
          ),
          child: Container(
          height: 80,
          margin: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_8),
          padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_16),
          decoration: BoxDecoration(
            color: ColorHelper.whiteColor,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), offset: const Offset(0, 2), blurRadius: 8)],
            border: isYou ? Border.all(color: ColorHelper.secondaryColor, width: 2) : null,
          ),
          child: Row(
            children: [
              Container(
                width: 40, height: 40, alignment: Alignment.center,
                decoration: const BoxDecoration(color: ColorHelper.primaryColor, shape: BoxShape.circle),
                child: Text('${e.rank}', style: TextStyle(color: Colors.white, fontWeight: FontHelper.bold)),
              ),
              const SizedBox(width: DimensHelper.dimens_16),
              CircleAvatar(
                radius: 24,
                backgroundColor: ColorHelper.grey100,
                child: Text(e.shortName, style: TextStyle(fontWeight: FontHelper.bold, color: ColorHelper.primaryColor)),
              ),
              const SizedBox(width: DimensHelper.dimens_16),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(child: Text(e.name, maxLines: 1, overflow: TextOverflow.ellipsis)),
                        if (isYou) Container(margin: const EdgeInsets.only(left: 8), padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: ColorHelper.secondaryColor, borderRadius: BorderRadius.circular(12)), child: const Text('You', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white))),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(unitValue(e), style: TextStyle(color: ColorHelper.greyColor)),
                  ],
                ),
              ),
              const SizedBox(width: DimensHelper.dimens_16),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(children: [Icon(a, color: arrowColor, size: 18), Text('${e.percentage.toStringAsFixed(2)}%')]),
                  const SizedBox(height: 2),
                  Text('${e.percentageType == 'down' ? '↓' : e.percentageType == 'up' ? '↑' : '—'} ${deltaUnit(e)}', style: TextStyle(color: ColorHelper.greyColor, fontSize: FontHelper.size_12)),
                ],
              ),
            ],
          ),
        ),
        );
      }).toList().cast<Widget>(),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  final String title;
  const _SectionHeading({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: GoogleFonts.beVietnamPro(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: ColorHelper.primaryColor,
      ),
    );
  }
}

class _WeeklyProgressCard extends StatelessWidget {
  final ProgressItem progress;
  final LeaderboardMetric metric;
  const _WeeklyProgressCard({required this.progress, required this.metric});

  @override
  Widget build(BuildContext context) {
    final isUp = progress.type == 'up';
    final isDown = progress.type == 'down';
    final Color accent = isUp
        ? const Color(0xFFE8B621)
        : isDown
            ? const Color(0xFFDC2626)
            : ColorHelper.greyColor.withOpacity(0.9);
    final IconData arrow = isUp
        ? Icons.trending_up_rounded
        : isDown
            ? Icons.trending_down_rounded
            : Icons.trending_flat_rounded;

    String unitLabel() {
      switch (metric) {
        case LeaderboardMetric.steps:
          return 'steps';
        case LeaderboardMetric.distance:
          return 'km';
        case LeaderboardMetric.calories:
          return 'cal';
      }
    }

    String valueText() {
      final sign = isUp ? '+' : isDown ? '-' : '';
      if (metric == LeaderboardMetric.distance) {
        return '$sign${(progress.value as num).toDouble().toStringAsFixed(1)} ${unitLabel()} from last week';
      }
      return '$sign${(progress.value as num).toInt()} ${unitLabel()} from last week';
    }

    final List<Color> grad = isUp
        ? [const Color(0xFFF8FAFC), const Color(0xFFFFF4C2)]
        : isDown
            ? [const Color(0xFFF8FAFC), const Color(0xFFFEE2E2)]
            : [const Color(0xFFF8FAFC), const Color(0xFFEFF6FF)];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: grad),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 24, offset: const Offset(0, 10))],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.9), shape: BoxShape.circle),
            child: Icon(arrow, color: accent, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Your Weekly Progress', style: GoogleFonts.beVietnamPro(fontSize: 18, fontWeight: FontWeight.w700, color: ColorHelper.primaryColor)),
                const SizedBox(height: 6),
                Text(valueText(), style: GoogleFonts.amiko(fontSize: 14, color: ColorHelper.greyColor)),
              ],
            ),
          ),
          Text(
            '${(progress.percentage as num).toStringAsFixed(0)}%',
            style: GoogleFonts.beVietnamPro(fontSize: 28, fontWeight: FontWeight.w700, color: accent),
          ),
        ],
      ),
    );
  }
}

class _YourPerformanceTiles extends StatelessWidget {
  final YourPerformance perf;
  const _YourPerformanceTiles({required this.perf});

  @override
  Widget build(BuildContext context) {
    Widget tile({required Color bg, required Color iconBg, required IconData icon, required String label, required String value}) {
      return Expanded(
        child: Container(
          height: 132,
          margin: const EdgeInsets.symmetric(horizontal: 6),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 8)),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(8)),
                child: Icon(icon, color: ColorHelper.primaryColor, size: 20),
              ),
              const SizedBox(height: 8),
              Text(label, style: GoogleFonts.amiko(fontSize: 12, color: ColorHelper.greyColor), textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 6),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.beVietnamPro(fontSize: 17, fontWeight: FontWeight.w700, color: ColorHelper.primaryColor),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          tile(
          bg: const Color(0xFFF1F5FF),
          iconBg: const Color(0xFFE0E7FF),
          icon: Icons.directions_walk_rounded,
          label: 'Total steps',
          value: (perf.steps).toString(),
        ),
          tile(
          bg: const Color(0xFFF5F3FF),
          iconBg: const Color(0xFFEDE9FE),
          icon: Icons.near_me_rounded,
          label: 'Distance',
          value: perf.distance.toStringAsFixed(1) + ' km',
        ),
          tile(
          bg: const Color(0xFFFFF7ED),
          iconBg: const Color(0xFFFFEDD5),
          icon: Icons.local_fire_department_rounded,
          label: 'Calories',
          value: perf.calories.toStringAsFixed(0),
        ),
        ],
      ),
    );
  }
}


