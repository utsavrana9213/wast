import 'package:centavizers/screens/Rewards/gift_card_screen.dart';
import 'package:centavizers/screens/leaderboard/leaderboard_screen.dart';
import 'package:centavizers/cubits/leaderboard/leaderboard_cubit.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';


class BottomBarTabs extends StatefulWidget {
  const BottomBarTabs({super.key});

  @override
  State<BottomBarTabs> createState() => _BottomBarTabsState();
}

class _BottomBarTabsState extends State<BottomBarTabs> {

  int _selectedIndex = 0;
  WalletBalanceCubit? _walletCubitLocal; // fallback if not provided higher up
  DateTime? _lastWalletFetchAt;
  static const Duration _walletFetchThrottle = Duration(seconds: 15);

  static final List<Widget> _widgetOptions = [
    ShowCaseWidget(builder: (context) => const HomeScreen()),
    const ChallengeScreen(),
    BlocProvider(
      create: (_) => LeaderboardCubit(),
      child: const LeaderboardScreen(),
    ),
    const NestedRewardScreen(),
    const GiftCardScreen(fromNavigation: false,),
  ];



  // bool isButtonVal = false;
  //
  // makeApiCall() async {
  //   WidgetsBinding.instance.addPostFrameCallback((value) {
  //     context.read<LastApiCallCubit>().makeApiCall();
  //     context.read<TargetGoalCubit>().targetedGoal();
  //     context.read<TotalNotifyCountCubit>().totalNotifyCount();
  //   });
  //   if (Platform.isIOS) {context.read<HealthCubit>().fetchCurrentMonthData(context);}
  //   else if(Platform.isAndroid){
  //     if (StorageHelper().getGoogleToken().isNotEmpty) {
  //       setState(() {isButtonVal = true;});
  //       fetchFitnessData(context).then((value) {
  //         setState(() {isButtonVal = false;});
  //         WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
  //           context.read<GetHealthDateCubit>().getHealthDate(showLoader: true);
  //           context.read<GraphCubit>().getWeekGraph(typeMode: "week");
  //           context.read<BarChartCubit>().getBarChart(startDate: minDate.toString(), endDate: maxDate.toString());
  //         });
  //       });
  //     }
  //     else {
  //       toastMessage(AppString.pleaseSignUpWithGoogle);
  //     }
  //   }
  //   else {
  //     toastMessage("Please check unsupported platform!");
  //   }
  // }



  void _onItemTapped(int index){
    setState(() {_selectedIndex = index;});
    if (index == 0) {
      _fetchWalletBalanceIfStale();
    }
    // if(_selectedIndex == 0) {
    //   activeAlertDialog(context, makeApiCall);
    // }
  }


  late LocationCubit _locationCubit;



  @override
  void initState() {
    _locationCubit = LocationCubit();
    _locationCubit.getCurrentLocation();
    getGreeting();
    deepLinkMainFunction();
    PushNotification().requestPermission();
    // Fetch wallet balance once after first frame when landing on Home
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_selectedIndex == 0) {
        _fetchWalletBalanceIfStale();
      }
    });
    super.initState();
  }


  @override
  void dispose() {
    _walletCubitLocal?.close();
    _locationCubit.close();
    super.dispose();
  }

  // callingBgLocation() async {
  //   await checkLocationPermissions();
  //   startBackgroundLocation();
  // }


  String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return "Good Morning";
    } else if (hour < 18) {
      return "Good Afternoon";
    } else {
      return "Good Evening";
    }
  }


  @override
  Widget build(BuildContext context) {return userDataLoaded ();}


  Widget userDataLoaded () {
    return DoublePressToExit(
      child: Scaffold(
        backgroundColor: _selectedIndex == 3 ? Colors.black : Colors.white,
        appBar: _buildAppBar(),
        body: UpgradeAlert(
          showIgnore: false,
          dialogStyle: UpgradeDialogStyle.cupertino,
          child: IndexedStack(
            index: _selectedIndex,
            children: _widgetOptions,
            // child: Center(child: _widgetOptions[_selectedIndex])),
          ),
        ),
        // body: _widgetOptions[_selectedIndex],
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(
            color: ColorHelper.primaryColor,
            borderRadius:  BorderRadius.only(
                topRight: Radius.circular(DimensHelper.dimens_20),
                topLeft: Radius.circular(DimensHelper.dimens_20)
            ),
          ),
          child: BottomNavigationBar(
            selectedFontSize: 12.0,
            unselectedFontSize: 12.0,
            // backgroundColor: AppColor.bgColor,
            backgroundColor: Colors.transparent,
            type: BottomNavigationBarType.fixed,
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            elevation: 0.0,
            selectedItemColor: ColorHelper.whiteColor,
            unselectedItemColor: ColorHelper.whiteColor,
            items:  [
              BottomNavigationBarItem(
                // key: homeKey,
                  icon: barImageIcons(image: AppImages.homeIcon),
                  tooltip: AppString.home,
                  activeIcon:  barImageIcons(
                      image: AppImages.homeIcon,
                      color: ColorHelper.whiteColor
                  ),
                  label: AppString.home),
              BottomNavigationBarItem(
                // key: homeKey,
                  icon: barImageIcons(image: AppImages.challengeIcon),
                  tooltip: AppString.challenge,
                  activeIcon:  barImageIcons(
                      image: AppImages.challengeIcon,
                      color: ColorHelper.whiteColor
                  ),
                  label: AppString.challenge),
              const BottomNavigationBarItem(
                  icon: Icon(Icons.leaderboard, size: 22, color: Colors.grey),
                  tooltip: 'Leaderboard',
                  activeIcon: Icon(Icons.leaderboard, color: Colors.white, size: 22),
                  label: 'Leaderboard'),
              BottomNavigationBarItem(
                // key: homeKey,
                  icon: barImageIcons(image: AppImages.rewardIcon),
                  tooltip: AppString.rewards,
                  activeIcon:  barImageIcons(
                      image: AppImages.rewardIcon,
                      color: ColorHelper.whiteColor
                  ),
                  label: AppString.rewards),
              const BottomNavigationBarItem(
                // key: homeKey,
                  icon:  Icon(Icons.storefront_outlined, size: 22,color:  Colors.grey,),
                  tooltip: AppString.store,
                  activeIcon:  Icon(Icons.storefront_outlined, color: Colors.white, size: 22,),
                  label: AppString.store),

            ],
          ),
        ),
      ),
    );
  }

  Widget userDataLoading () {
    return Scaffold(
      backgroundColor: ColorHelper.whiteColor,
      body: Center(
        child: loadingIndicator(),
      ),
    );
  }

  Widget userDataError () {
    return  const Scaffold(
      backgroundColor: ColorHelper.whiteColor,
      body: Center(
        child: Text(AppString.somethingWentWrong,
            style: TextStyle(fontWeight: FontHelper.medium,
                color: ColorHelper.blackColor,
                fontSize: FontHelper.size_18)),
      ),
    );
  }


  barImageIcons({image,color}){
    return Image.asset(
      image,
      height: DimensHelper.dimens_22,
      color: color ?? ColorHelper.greyIcon2Color,
    );
  }

//----appbar here-----

  _buildAppBar(){
    return
      _selectedIndex == 3 ? null : AppBar(
      backgroundColor: ColorHelper.whiteColor,
      elevation: DimensHelper.dimens_0,
      automaticallyImplyLeading: false,
      title: switch (_selectedIndex) {
        0 => ListTile(
          onTap: () => Navigator.pushNamed(context, RouteName.editProfile),
          contentPadding: EdgeInsets.zero,
          dense: true,
          leading: SizedBox(
            width: context.globalSize.height / DimensHelper.dimens_20,
            height: context.globalSize.height / DimensHelper.dimens_20,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // Profile avatar
                Positioned.fill(
                  child: context.watch<StorageCubit>().storage.profileImage.isNotEmpty ?
                  profileCacheImage(
                      width: context.globalSize.height / DimensHelper.dimens_20,
                      height:  context.globalSize.height / DimensHelper.dimens_20,
                      imageUrl: context.watch<StorageCubit>().storage.profileImage) :
                  (StorageHelper().getProfileImage().toString().isNotEmpty &&
                      StorageHelper().getProfileImage().toString() != "null")
                      ? profileCacheImage(
                      width: context.globalSize.height / DimensHelper.dimens_20,
                      height:  context.globalSize.height / DimensHelper.dimens_20,
                      imageUrl: StorageHelper().getProfileImage())
                      : customAssetImage(
                    bgColor: ColorHelper.primaryColor,
                    imgName: AppImages.userProfileIcon,
                    height: context.globalSize.height / DimensHelper.dimens_22,
                  ),
                ),
                // Greeting bubble overlay near the avatar
                Positioned(
                  left: (context.globalSize.height / DimensHelper.dimens_20) * 0.6,
                  top: -6,
                  child: _GreetingBubble(text: getGreeting()),
                ),
              ],
            ),
          ),
          title: const SizedBox.shrink(),
        ),
        1 => const Text('${AppString.challenge}s',
            style: TextStyle(
              fontSize: DimensHelper.dimens_20,
              color: ColorHelper.primaryColor,
              fontWeight: FontWeight.bold,
            )),
        2 => const Text('${AppString.rewardAchievement}s',
            style: TextStyle(
              fontSize: DimensHelper.dimens_20,
              color: ColorHelper.primaryColor,
              fontWeight: FontWeight.bold,
            )),
        3 => const Text(AppString.store,
            style: TextStyle(
              fontSize: DimensHelper.dimens_20,
              color: ColorHelper.primaryColor,
              fontWeight: FontWeight.bold,
            )),
        _ => null, // Default case for all other values
      },

      actions: switch (_selectedIndex) {
        0 => [
          // Wallet balance + coin icon (only coin is tappable)
          Builder(builder: (context){
            // Prefer provided cubit; otherwise create a local one and fetch once
            WalletBalanceCubit? provided;
            try { provided = context.read<WalletBalanceCubit>(); } catch (_) { provided = null; }
            final cubit = provided ?? (_walletCubitLocal ??= WalletBalanceCubit());

            return BlocBuilder<WalletBalanceCubit, WalletBalanceState>(
              bloc: cubit,
              builder: (context, state) {
                String balanceText = StorageHelper().getWalletBalance().toString();
                if (state is WalletBalanceLoaded) {
                  balanceText = state.walletBalanceModel.data?.balance?.toString() ?? balanceText;
                }
                return Row(
                  children: [
                    // Refresh button
                    GestureDetector(
                      onTap: () => _fetchWalletBalanceIfStale(force: true),
                      child: Tooltip(
                        message: "Refresh balance",
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: ColorHelper.greyIcon2Color),
                            shape: BoxShape.circle,
                          ),
                          padding: const EdgeInsets.all(DimensHelper.dimens_2),
                          margin: const EdgeInsets.only(right: DimensHelper.dimens_6),
                          child: const Icon(Icons.refresh, size: 18),
                        ),
                      ),
                    ),
                    // Balance text
                    Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: Text(
                        balanceText.isEmpty ? '0' : balanceText,
                        style: const TextStyle(
                          fontSize: FontHelper.size_14,
                          fontWeight: FontHelper.bold,
                          color: ColorHelper.blackColor,
                          shadows: [Shadow(color: Color(0x33000000), blurRadius: 2, offset: Offset(0, 1))],
                        ),
                      ),
                    ),
                    // Coin icon (tappable)
                    Tooltip(
                      message: "wallet",
                      child: customAssetImage(
                          onTap: () => Navigator.pushNamed(context, RouteName.wallet),
                          imgName: AppImages.goldCoinIcon,
                          height: context.globalSize.height/DimensHelper.dimens_20),
                    ),
                  ],
                );
              },
            );
          }),

          const SizedBox(width: DimensHelper.dimens_10),
          notificationCount(context: context),
          const SizedBox(width: DimensHelper.dimens_6),
          GestureDetector(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingScreen()));
              },
              child: const Tooltip(
                  message: "settings",
                  child: Icon(Icons.settings,color: ColorHelper.primaryColor, size: 30,))),
          const SizedBox(width: DimensHelper.dimens_18),
        ],
        1 => [],
        2 => [Tooltip(message: "wallet",
          child: customAssetImage(imgName: AppImages.goldCoinIcon,
              onTap: () => Navigator.pushNamed(context, RouteName.wallet),
              height: context.globalSize.height/DimensHelper.dimens_20),
        ),
          const SizedBox(width: DimensHelper.dimens_12)],
        3 => [],
        _ => null, // Default case for all other values
      },

    );
  }

  void _fetchWalletBalanceIfStale({bool force = false}) {
    WalletBalanceCubit? provided;
    try { provided = context.read<WalletBalanceCubit>(); } catch (_) { provided = null; }
    final cubit = provided ?? (_walletCubitLocal ??= WalletBalanceCubit());
    final now = DateTime.now();
    if (force || _lastWalletFetchAt == null || now.difference(_lastWalletFetchAt!) > _walletFetchThrottle) {
      _lastWalletFetchAt = now;
      cubit.getWalletBalanceData();
    }
  }


}

// Lightweight, self-contained greeting bubble
class _GreetingBubble extends StatefulWidget {
  final String text;
  const _GreetingBubble({required this.text});

  @override
  State<_GreetingBubble> createState() => _GreetingBubbleState();
}

class _GreetingBubbleState extends State<_GreetingBubble> with SingleTickerProviderStateMixin {
  late final AnimationController _appearCtrl;
  late final Animation<double> _scale;
  late final Animation<Offset> _slide;
  late final Animation<double> _fadeIn;
  double _opacity = 1.0;
  bool _hidden = false;

  @override
  void initState() {
    super.initState();
    _appearCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _scale = Tween<double>(begin: 0.8, end: 1.0)
        .animate(CurvedAnimation(parent: _appearCtrl, curve: Curves.easeOutBack));
    _slide = Tween<Offset>(begin: const Offset(0.08, 0.12), end: Offset.zero)
        .animate(CurvedAnimation(parent: _appearCtrl, curve: Curves.easeOut));
    _fadeIn = CurvedAnimation(parent: _appearCtrl, curve: Curves.easeOut);
    _appearCtrl.forward();

    // Hide after 5 seconds with fade out
    Future.delayed(const Duration(seconds: 5), () {
      if (!mounted) return;
      setState(() { _opacity = 0.0; });
      Future.delayed(const Duration(milliseconds: 400), () {
        if (!mounted) return;
        setState(() { _hidden = true; });
      });
    });
  }

  @override
  void dispose() {
    _appearCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_hidden) return const SizedBox.shrink();
    final String emoji = widget.text.contains('Morning')
        ? '🌞'
        : widget.text.contains('Evening')
            ? '🌅'
            : '🌤️';
    return AnimatedOpacity(
      opacity: _opacity,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOut,
      child: SlideTransition(
        position: _slide,
        child: ScaleTransition(
          scale: _scale,
          child: Container(
            constraints: const BoxConstraints(maxWidth: 220),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.white, Color(0xFFF8FAFF)],
              ),
              borderRadius: BorderRadius.circular(18),
              boxShadow: const [
                BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3)),
              ],
              border: Border.all(color: Color(0x15000000)),
            ),
            child: Text(
              '$emoji  ${widget.text}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.black87,
                fontSize: FontHelper.size_16,
                fontWeight: FontHelper.medium,
                letterSpacing: 0.2,
                shadows: [Shadow(color: Color(0x14000000), blurRadius: 1, offset: Offset(0, 1))],
              ),
            ),
          ),
        ),
      ),
    );
  }
}




Widget notificationCount({required BuildContext context}) {
  return Tooltip(
    message: "notifications",
    child: GestureDetector(
      onTap: () => Navigator.pushNamed(context, RouteName.notifications),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          customAssetImage(
            onTap: () => Navigator.pushNamed(context, RouteName.notifications),
            imgName: AppImages.notifyBallIcon,
            height: context.globalSize.height / DimensHelper.dimens_20,
          ),
          BlocConsumer<TotalNotifyCountCubit, TotalNotifyCountState>(
            listener: (context, state) {
              if (state is TotalNotifyCountLoaded) {}},
            builder: (context, state) {
              if (state is TotalNotifyCountLoaded) {
                return (state.TotalNotifyCountModel.data?.notificationCount.toString() == "0")
                    ? const SizedBox()
                    : Positioned(
                  top: -6,
                  left: 0,
                  child: Container(
                    padding: const EdgeInsets.all(DimensHelper.dimens_8),
                    decoration: BoxDecoration(
                      color: ColorHelper.primaryColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: ColorHelper.whiteColor),
                    ),
                    child: Text(
                      (state.TotalNotifyCountModel.data?.notificationCount ?? 0) >= 10
                          ? "10+"
                          : (state.TotalNotifyCountModel.data?.notificationCount ?? 0).toString(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: ColorHelper.whiteColor,
                        fontSize: DimensHelper.dimens_14,
                        fontWeight: FontHelper.medium,
                      ),
                    ),
                  ),
                );
              }
              else if (state is TotalNotifyCountLoading) {
                return Padding(
                  padding: const EdgeInsets.all(DimensHelper.dimens_4),
                  child: cirProIndicator(DimensHelper.dimens_10, color: ColorHelper.primaryColor),
                );
              } else {
                return const SizedBox();
              }
            },
          ),
        ],
      ),
    ),
  );
}
