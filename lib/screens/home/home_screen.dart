import 'dart:math';
import 'package:centavizers/cubits/target_goal/target_goal_cubit.dart';
import 'package:centavizers/models/home_model/home_banners.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:centavizers/cubits/wallet/show_login_coin/login_coin_cubit.dart';
import 'package:centavizers/cubits/wallet/show_login_coin/login_coin_state.dart';
import 'package:centavizers/cubits/wallet/collect_login_coin/collect_login_coin_cubit.dart';
import 'package:centavizers/cubits/wallet/collect_login_coin/collect_login_coin_state.dart';
import '../../widgets/coins_animation.dart';
import '../../helpers/storage_helper.dart';
import 'package:flutter/material.dart';
import 'wallet_component/challenge_banner_content.dart';

import '../../components/show_image_dialog.dart';
import '../../walkthrough/widgets/floating_walkthrough_button.dart';
import '../../walkthrough/widgets/centavizer_walkthrough_popup.dart';
import '../../walkthrough/constants/walkthrough_constants.dart';
import 'package:intl/intl.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:centavizers/screens/leaderboard/leaderboard_screen.dart';
import 'package:centavizers/cubits/leaderboard/leaderboard_cubit.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey _syncButtonKey = GlobalKey();
  final GlobalKey _syncAndroidButtonKey = GlobalKey();
  bool isButtonVal = false;

  // Daily login auto-claim state
  final LoginCoinCubit _loginCoinCubit = LoginCoinCubit();
  final CollectLoginCoinCubit _collectLoginCoinCubit = CollectLoginCoinCubit();
  bool _showCoinsAnimation = false;
  bool _dailyLoginAutoClaimed = false;
  int _claimedCoinsAmount = 0;
  
  // Walkthrough state
  bool _showWalkthroughButton = false;
  bool _justSynced = false; // ephemeral success flag for 2s feedback
  bool _wasSyncingIOS = false; // track iOS loading transitions
  bool _didAutoSync = false; // ensure auto-sync runs only once

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<TotalNotifyCountCubit>().totalNotifyCount();
      context.read<NearByRewardCubit>().getNearByRewardData();
      context.read<UpcomingChallengesCubit>().getHomeBanners();
      // ShowCaseWidget.of(context).startShowCase([_syncButtonKey, _syncAndroidButtonKey]); // Disabled tutorial steps
        // Alarm.stopAll;

      // Fetch daily login rewards on home load
      _loginCoinCubit.getLoginCoinData();

      // Log current user id for debugging
      final id = StorageHelper().getUserId();
      debugPrint('UserID: $id');
      debugPrint('========== DAILY LOGIN AUTO-CLAIM FLOW STARTING ==========');
      
      // Auto-sync health/last-api data once on first home load
      if (!_didAutoSync) {
        _didAutoSync = true;
        makeApiCall();
      }

      // Show walkthrough button after delay
      Future.delayed(WalkthroughConstants.floatingButtonDelay, () {
        if (mounted) {
          setState(() {
            _showWalkthroughButton = true;
          });
        }
      });
    });
    super.initState();
  }
  
  // Show walkthrough modal
  void _showWalkthrough() {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Walkthrough',
      transitionDuration: WalkthroughConstants.animationMedium,
      pageBuilder: (context, animation, secondaryAnimation) {
        // Check if dark mode is enabled
        final isDarkMode = Theme.of(context).brightness == Brightness.dark;
        return CentavizerWalkthroughPopup(isDarkMode: isDarkMode);
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
    );
  }

  // Formats relative time for last synced status
  String _formatRelative(DateTime? dt){
    if (dt == null) return '';
    final now = DateTime.now();
    final diff = now.difference(dt);
    if (diff.inSeconds < 10) return 'just now';
    if (diff.inMinutes < 1) return '${diff.inSeconds}s ago';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return DateFormat('MMM d, hh:mm a').format(dt);
  }

//  Api caller function------
  makeApiCall() async {
    WidgetsBinding.instance.addPostFrameCallback((value) {
      // Kick ancillary refreshes; actual last-synced timestamp will be updated on completion
      context.read<TargetGoalCubit>().targetedGoal();
      context.read<TotalNotifyCountCubit>().totalNotifyCount();
      context.read<NearByRewardCubit>().getNearByRewardData();
    });
      if (Platform.isIOS) {context.read<HealthCubit>().fetchCurrentMonthData(context);}
      else if(Platform.isAndroid){
        if (StorageHelper().getGoogleToken().isNotEmpty) {
          setState(() {isButtonVal = true;});
          fetchFitnessData(context).then((value) {
            setState(() {isButtonVal = false;});
            _setJustSyncedFlash();
            // Update last-synced timestamp right after successful sync completes
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                context.read<LastApiCallCubit>().makeApiCall();
              }
            });
            WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
              context.read<GetHealthDateCubit>().getHealthDate(showLoader: true);
              context.read<GraphCubit>().getWeekGraph(typeMode: "week");
              context.read<BarChartCubit>().getBarChart(startDate: minDate.toString(), endDate: maxDate.toString());
            });
          });
        }
        else {
          toastMessage(AppString.pleaseSignUpWithGoogle);
        }
      }
      else {
        toastMessage("Please check unsupported platform!");
      }
  }

  void _setJustSyncedFlash(){
    if (!mounted) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState((){ _justSynced = true; });
      Future.delayed(const Duration(seconds: 2), (){
        if (!mounted) return;
        setState((){ _justSynced = false; });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _loginCoinCubit),
        BlocProvider.value(value: _collectLoginCoinCubit),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<LoginCoinCubit, LoginCoinState>(
            listener: (context, state) {
              debugPrint('DailyLogin: LoginCoinCubit state = ${state.runtimeType}');
              if (_dailyLoginAutoClaimed) {
                debugPrint('DailyLogin: _dailyLoginAutoClaimed=true, skipping');
                return;
              }
              if (state is LoginCoinLoaded) {
                final today = DateTime.now();
                final todayKey = "${today.year.toString().padLeft(4,'0')}-${today.month.toString().padLeft(2,'0')}-${today.day.toString().padLeft(2,'0')}";
                final lastDate = StorageHelper().getDailyLoginAutoClaimDate();
                debugPrint('DailyLogin: lastAutoClaimDate="$lastDate", todayKey="$todayKey"');
                if (lastDate == todayKey) {
                  debugPrint('DailyLogin: ✗ already auto-claimed today, skipping');
                  return;
                }
                final dataList = state.loginCoinsModel?.data ?? [];
                debugPrint('DailyLogin: ✓ API returned ${dataList.length} daily login items');
                for (int i = 0; i < dataList.length; i++) {
                  final item = dataList[i];
                  debugPrint('  → item[$i]: id=${item.sId}, status="${item.status}", coins=${item.coins}');
                }
                String pendingId = "";
                int claimedCoins = 0;
                for (final item in dataList) {
                  final status = (item.status?.toString() ?? '').toLowerCase();
                  final id = item.sId?.toString() ?? '';
                  if (status != 'claimed' && id.isNotEmpty) {
                    pendingId = id;
                    claimedCoins = item.coins ?? 0;
                    break;
                  }
                }
                if (pendingId.isNotEmpty) {
                  debugPrint('DailyLogin: ✓ UNCLAIMED found → rewardId=$pendingId, coins=$claimedCoins — calling claim API…');
                  _dailyLoginAutoClaimed = true;
                  _claimedCoinsAmount = claimedCoins;
                  _collectLoginCoinCubit.getCollectLoginCoinData(sId: pendingId);
                  StorageHelper().setDailyLoginAutoClaimDate(todayKey);
                } else {
                  debugPrint('DailyLogin: ✗ NO unclaimed reward (all claimed or empty list)');
                }
              }
            },
          ),
          BlocListener<CollectLoginCoinCubit, CollectLoginCoinState>(
            listener: (context, state) {
              debugPrint('DailyLogin: CollectLoginCoinCubit state = ${state.runtimeType}');
              if (state is CollectLoginCoinLoaded) {
                debugPrint('DailyLogin: ✓ Claim API success → triggering animation with $_claimedCoinsAmount coins');
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  context.read<LoginCoinCubit>().getLoginCoinData();
                });
                setState(() { 
                  _showCoinsAnimation = true; 
                  debugPrint('DailyLogin: _showCoinsAnimation = $_showCoinsAnimation');
                });
              }
            },
          ),
          // Move iOS Health sync side-effects out of builder to avoid setState during build
          BlocListener<HealthCubit, HealthState>(
            listener: (context, state) {
              if (!Platform.isIOS) return;
              if (_wasSyncingIOS && !state.isLoading) {
                _wasSyncingIOS = false;
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (!mounted) return;
                  // Avoid setState during build: only refresh timestamp source
                  context.read<LastApiCallCubit>().makeApiCall();
                });
              } else if (state.isLoading) {
                _wasSyncingIOS = true;
              }
            },
          ),
        ],
        child: Scaffold(
          body: Stack(
            children: [
              CustomRefreshLoader(
          child: Padding(
            padding: const EdgeInsets.all(DimensHelper.dimens_20),
            child: Column(
                children: [
                  // BannerSection(indexVal: 2),
                  buildBannerSection(context, 1),

                  // Sync latest fitness data section (timestamp + button)
                  Platform.isIOS
                      ? BlocBuilder<HealthCubit, HealthState>(
                          builder: (context, hstate) {
                            return BlocBuilder<LastApiCallCubit, String>(
                              builder: (context, lastTimeText) {
                                return _SyncLatestSection(
                                  isSyncing: hstate.isLoading,
                                  isOnline: true,
                                  onSync: () => makeApiCall(),
                                  justSynced: _justSynced,
                                  lastSyncedText: lastTimeText,
                                );
                              },
                            );
                          },
                        )
                      : BlocBuilder<LastApiCallCubit, String>(
                          builder: (context, lastTimeText) {
                            return _SyncLatestSection(
                              isSyncing: isButtonVal,
                              isOnline: true,
                              onSync: () => makeApiCall(),
                              justSynced: _justSynced,
                              lastSyncedText: lastTimeText,
                            );
                          },
                        ),



                  BlocBuilder<GetHealthDateCubit, GetHealthDateState>(
                  builder: (context, state) {
                    if (state is GetHealthDateLoading) return const CircularProgress();
                    if (state is GetHealthDateError) return const CircularProgress();
                    if (state is GetHealthDateLoaded) {
                      final healthData = state.healthFilterModel.data ?? [];
                      if (healthData.isEmpty) {return const CircularProgress();}
                      final stepItem = healthData.firstWhere((e) => e.steps != null,
                        orElse: () => healthData.first,
                      );
                      return CircularProgressLoaded(loadedData: stepItem);
                    }
                    return const SizedBox();
                  },
                ),



                  //-------------
                 // const NearRewardCarousel(homeScreen: true),
                  //-------------

                  BlocBuilder<GetHealthDateCubit, GetHealthDateState>(
                    builder: (context, state) {
                      if (state is GetHealthDateLoading) return commonBoxShimmer();
                      if (state is GetHealthDateError) return const Center(child: Text("Error fetching data"));
                      if (state is GetHealthDateLoaded) {
                        final healthData = state.healthFilterModel.data ?? [];
                        if (healthData.isEmpty) {return  commonBoxShimmer();}
                        final stepItem = healthData.firstWhere((e) => e.steps != null);
                        final distanceItem = healthData.firstWhere((e) => e.distanceKm != null);
                        // final sleepItem = healthData.firstWhere((e) => e.sleepHours != null);
                        final caloriesItem = healthData.firstWhere((e) => e.kal != null);
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Flexible(
                              // height: context.globalSize.height / DimensHelper.dimens_12,
                              child: commonBox(
                                titleText: stepItem.steps?.toString() ?? "----",
                                subTitleText: stepItem.type ?? "Steps",
                              ),
                            ),
                            Flexible(
                              // height: context.globalSize.height / DimensHelper.dimens_12,
                              child: commonBox(
                                titleText: distanceItem.distanceKm?.toStringAsFixed(2) ?? "----",
                                subTitleText: distanceItem.type ?? "Distance",
                                bgColor: ColorHelper.primaryColor,
                                titleColor: ColorHelper.whiteColor,
                                subTitleTextColor: ColorHelper.whiteColor,
                              ),
                            ),
                            Flexible(
                              // height: context.globalSize.height / DimensHelper.dimens_12,
                              child: commonBox(
                                titleText: caloriesItem.kal?.toString() ?? "----",
                                subTitleText: caloriesItem.type ?? "calories",
                                // titleText: sleepItem.sleepHours?.toString() ?? "----",
                                // subTitleText: sleepItem.type ?? "Sleep",
                            ),
                            ),
                          ],
                        );
                      }
                      return const SizedBox();
                    },
                  ),

                  const SizedBox(height: DimensHelper.dimens_40),

                  const TabBarViewUi(),

                  const SizedBox(height: DimensHelper.dimens_40),

                  const BatGraphView(),

                  const SizedBox(height: DimensHelper.dimens_30),

                  const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(AppString.upcomingChallenge,
                        style: TextStyle(
                          fontSize: DimensHelper.dimens_14,
                          color: ColorHelper.blackColor,
                          fontWeight: FontWeight.bold,
                        ),
                      )),

                  const SizedBox(height: DimensHelper.dimens_30),


                  buildBannerSection(context, 2),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => Navigator.pushNamed(context, RouteName.allUpComingChallenge),
                      child: const Text(AppString.viewAll),
                    ),
                  ),
                ],
              ),
          ),
              ),
              if (_showCoinsAnimation)
                Positioned.fill(
                  child: CoinsAnimation(
                    coinCount: 12,
                    duration: const Duration(milliseconds: 2000),
                    addedAmount: _claimedCoinsAmount,
                    onAnimationComplete: () {
                      debugPrint('DailyLogin: Animation completed');
                      setState(() { _showCoinsAnimation = false; });
                    },
                  ),
                ),
              // Floating walkthrough button
              if (_showWalkthroughButton)
                FloatingWalkthroughButton(
                  onPressed: _showWalkthrough,
                  isDarkMode: Theme.of(context).brightness == Brightness.dark,
                ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => BlocProvider(
                  create: (_) => LeaderboardCubit(),
                  child: const LeaderboardScreen(),
                ),
              ),
            ),
            icon: const Icon(Icons.leaderboard),
            label: const Text('Test'),
            backgroundColor: ColorHelper.primaryColor,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _loginCoinCubit.close();
    _collectLoginCoinCubit.close();
    super.dispose();
  }

}

class _SyncLatestSection extends StatefulWidget {
  final bool isSyncing;
  final bool isOnline;
  final bool justSynced;
  final VoidCallback onSync;
  final String? lastSyncedText; // human readable (e.g., "5m ago") from existing cubit

  const _SyncLatestSection({
    required this.isSyncing,
    required this.isOnline,
    required this.onSync,
    required this.justSynced,
    this.lastSyncedText,
  });

  @override
  State<_SyncLatestSection> createState() => _SyncLatestSectionState();
}

class _SyncLatestSectionState extends State<_SyncLatestSection> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final width = constraints.maxWidth;
      final horizontal = width < 400 ? 16.0 : 24.0;

      final ts = widget.justSynced
          ? 'Synced just now'
          : 'Last synced • ${widget.lastSyncedText?.isNotEmpty == true ? widget.lastSyncedText : "—"}';

      final enabled = widget.isOnline && !widget.isSyncing;

      final buttonChild = widget.isSyncing
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            )
          : const Text(
              'Sync Latest Fitness Data',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            );

      final buttonCore = AnimatedScale(
        scale: _pressed ? 0.98 : 1.0,
        duration: const Duration(milliseconds: 160),
        curve: Curves.easeOut,
        child: Container(
          height: 56,
          width: double.infinity,
          decoration: BoxDecoration(
            color: ColorHelper.primaryColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(child: buttonChild),
        ),
      );

      final button = Semantics(
        label: 'Sync Latest Fitness Data',
        button: true,
        child: IgnorePointer(
          ignoring: !enabled,
          child: Opacity(
            opacity: widget.isOnline ? 1.0 : 0.6,
            child: GestureDetector(
              onTapDown: (_) => setState(() => _pressed = true),
              onTapCancel: () => setState(() => _pressed = false),
              onTapUp: (_) => setState(() => _pressed = false),
              onTap: widget.onSync,
              child: buttonCore,
            ),
          ),
        ),
      );

      return Padding(
        padding: EdgeInsets.symmetric(horizontal: horizontal, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ExcludeSemantics(
              excluding: false,
              child: Text(
                widget.justSynced ? 'Synced just now' : ts,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF6B7280),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 8),
            button,
          ],
        ).animate(target: 1),
      );
    });
  }
}


Widget buildBannerSection(BuildContext context, indexVal) {
  HomeBanners? homeBanners;
  return BlocBuilder<UpcomingChallengesCubit, UpcomingChallengesState>(
    builder: (context, state) {
      if (state is UpcomingChallengesLoading) {
        return commonBoxShimmer(
          height: 180.0,
        scrollDirection: Axis.vertical,
        itemCount: 1,
        gapPadding: const EdgeInsets.all(DimensHelper.dimens_0),
          padding: const EdgeInsets.symmetric(vertical:  DimensHelper.dimens_55),
              );}

      if (state is UpcomingChallengesError) return const Center(child: Text("Something went wrong!"));
      if (state is UpcomingChallengesLoaded) {
        return Column(
          children: [
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: state.upcomingChallengeModel.data != null && state.upcomingChallengeModel.data!.isNotEmpty
                  ? indexVal == 1
                  ? 1
                  : min(2, state.upcomingChallengeModel.data!.length)
                  : 0,
              // itemCount: state.upcomingChallengeModel.data?.length != 0
              //     ? indexVal == 1 ? 1 : state.upcomingChallengeModel.data?.length??0 : 0,
              separatorBuilder: (context, index) => const SizedBox(height: DimensHelper.dimens_16),
              itemBuilder: (context, index) {
                final challenge = state.upcomingChallengeModel.data?[index];
                // Format start date like the Upcoming tab
                final start = challenge?.startDate;
                String formatted = '';
                if (start != null && start.isNotEmpty) {
                  try { formatted = DateFormat('d MMM yyyy').format(DateTime.parse(start)); } catch (_) {}
                }
                return GestureDetector(
                  onTap: () => Navigator.pushNamed(
                    context,
                    RouteName.challengeDetail,
                    arguments: {"id": challenge?.id ?? "", "activeState": ""},
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // _buildBannerImage(image : challenge?.challengeImage??""),
                      buildBannerImage(context: context, image: challenge?.image ?? ""),

                      _buildGradientOverlay(),
                      // Match Upcoming tab banner content
                      buildNewBannerContent(
                        context,
                        title: challenge?.title ?? "No Title",
                        days: challenge?.goals?.map((e) => e.goal ?? "").join(", ") ?? "",
                        counts: challenge?.totalParticipants ?? 0,
                        profileList: null,
                        tags: "",
                      ),
                      if (formatted.isNotEmpty)
                        Positioned(
                          left: 16,
                          bottom: 16,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFF2196F3),
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: const [
                                BoxShadow(color: Color(0x33000000), blurRadius: 4, offset: Offset(0, 2)),
                              ],
                            ),
                            child: Text(
                              'Starting on $formatted',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),

            (state.homeBanners?.data.isNotEmpty ?? false)
                ? Column(
              children: [
                const SizedBox(height: 8.0,),
                _buildBanners(
                  state.homeBanners?.data[0].media ?? [],
                  context,
                  onTap: indexVal == 1
                      ? () => Navigator.pushNamed(context, RouteName.rewardsMap)
                      : null,
                )
              ],
            )
                : const SizedBox.shrink()
          ],
        );
      }
      return const SizedBox();
    },
  );
}

Widget _buildBanners(List<Media> media, BuildContext context, {VoidCallback? onTap}){
  return SizedBox(
    height: 160,
    child: ListView.builder(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: media.length,
        itemBuilder: (BuildContext context, int index){
          final image = ClipRRect(
            borderRadius: BorderRadius.circular(12.0),
            child: Image.network(
              media[index].url ?? "",
              fit: BoxFit.cover,
              width: MediaQuery.sizeOf(context).width-42,
            ),
          );
          if (index == 0 && onTap != null) {
            return GestureDetector(onTap: onTap, child: image);
          }
          return image;
        }),
  );
}

//------banner image ---

Widget buildBannerImage({required BuildContext context, String? image}) {
  return GestureDetector(
    onTap: () => showImageBottomSheet(context, image??''),
    child: customNetworkImage(
      bgColor: Colors.transparent,
      imgUrl:  image,
      height: 160,
      width: double.maxFinite,
      radius: DimensHelper.dimens_12,
      fit: BoxFit.fill,
        loadingWidget: Container(
          width: double.maxFinite,
          color: Colors.grey[300],
          child: const LoadingIndicator(
            indicatorType: Indicator.lineScale,
            colors: [ColorHelper.whiteColor],
            backgroundColor: ColorHelper.noColor,
            strokeWidth: DimensHelper.dimens_1,
          ),
        )
    ),
  );
}

//------gradient card back color with overlay support ---

Widget _buildGradientOverlay() {
  return Container(
    width: double.maxFinite,
    height: 160,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
      gradient: LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          ColorHelper.blackColor.withOpacity(0.95),
          ColorHelper.greyIcon2Color.withOpacity(0.0),
        ],
        stops: const [0.0, 1.0],
      ),
    ),
  );
}

//---- comman box for steps, distance, and calories-------

Widget commonBox({titleColor, bgColor, titleText, subTitleText, subTitleTextColor, padding, boxShadow}) {
  return Container(
    alignment: Alignment.center,
    padding: padding ?? const EdgeInsets.all(DimensHelper.dimens_8),
    margin: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_6),
    width: DimensHelper.dimens_100,
    // double.maxFinite,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
      color: bgColor ?? ColorHelper.whiteColor,
      border: Border.all(color: ColorHelper.greyIcon2Color),
      boxShadow: boxShadow ?? [
        BoxShadow(
          color: ColorHelper.greyColor.withOpacity(0.2),
          spreadRadius: 1,
          blurRadius: 3,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: Column(
      // mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(titleText ?? "----",
          style: TextStyle(
            color: titleColor ?? ColorHelper.primaryColor,
            fontSize: FontHelper.size_18,
            fontWeight: FontHelper.bold,
          ),),

        Text(subTitleText ?? "Total",
          maxLines: 1,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: subTitleTextColor ?? ColorHelper.greyIcon2Color,
            fontSize: FontHelper.size_12,
            fontWeight: FontHelper.medium,
          ),),
      ],
    ),
  );
}


//----shimmer data ----

Widget commonBoxShimmer({
  Axis scrollDirection = Axis.horizontal,
  int itemCount = 3,
  EdgeInsetsGeometry gapPadding = const EdgeInsets.symmetric(horizontal: 5.0),
  EdgeInsetsGeometry padding = const EdgeInsets.all(DimensHelper.dimens_8),
  double? height,
  Color? baseColor,
  Color? highlightColor,
}) {
  return SizedBox(
    height: height ?? DimensHelper.dimens_60,
    child: ListView.builder(
      scrollDirection: scrollDirection,
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return Padding(
          padding: gapPadding,
          child: Shimmer.fromColors(
            baseColor: baseColor ?? Colors.grey[300]!,
            highlightColor: highlightColor ?? Colors.grey[100]!,
            direction: ShimmerDirection.ltr,
            child: commonBox(
              padding: padding ?? const EdgeInsets.all(DimensHelper.dimens_8),
              titleText: "",
              boxShadow:  [ BoxShadow(
                color: ColorHelper.greyColor.withOpacity(0.0),
                spreadRadius: 0,
                blurRadius: 0,
                offset: const Offset(0, 0),
              ),
              ],
              subTitleText: "",
              bgColor: ColorHelper.whiteColor,
            ),
          ),
        );
      },
    ),
  );
}


//-----active alert------
 activeAlertDialog (BuildContext context) {
  return showCupertinoDialog(
    context: context,
    builder: (_) => CupertinoAlertDialog(
      title: const Text('Welcome Back!'),
      content: const Text('🔄 Don’t forget to update or sync your health data!'),
      actions: [
        CupertinoDialogAction(
          isDefaultAction: true,
          child: const Text('OK'),
          onPressed: () {
            // onCallBack();
            Navigator.of(context).pop();
          }
        ),
      ],
    ),
  );
}








