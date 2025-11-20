import 'package:centavizers/utils/globle_export_file.dart';
import 'package:intl/intl.dart';
import 'package:centavizers/network_manager/rest_client.dart';
import 'package:flutter/material.dart';
import '../home/wallet_component/challenge_banner_content.dart';
import '../home/wallet_component/joined_banner_content.dart';

class ChallengeScreen extends StatefulWidget {
  const ChallengeScreen({super.key});

  @override
  State<ChallengeScreen> createState() => _ChallengeScreenState();
}

class _ChallengeScreenState extends State<ChallengeScreen> {

  int _selectedIndex = 0;
  bool _loadedUpcoming = false;
  bool _loadedAvailable = false;
  bool _loadedJoined = false;
  final JoinNewChallengesCubit _joinNewCubit = JoinNewChallengesCubit();
  final Set<String> _joiningIds = {};
  final Set<String> _joinedIds = {};

  Future<void> _joinChallengeFromAvailable(String id) async {
    if (id.isEmpty || _joiningIds.contains(id) || _joinedIds.contains(id)) return;
    setState(() { _joiningIds.add(id); });
    try {
      final res = await RestClient.joinNewChallenge(sId: id);
      // Consider any non-error response as success; backend returns success flag typically
      setState(() {
        _joiningIds.remove(id);
        _joinedIds.add(id);
      });
    } catch (e) {
      setState(() { _joiningIds.remove(id); });
      toastMessage(AppString.somethingWentWrong);
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      // Default tab: Upcoming → lazy load
      if (!_loadedUpcoming) {
        _loadedUpcoming = true;
        context.read<UpcomingChallengesCubit>().getUpcomingChallengesData();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return  DefaultTabController(
      length: 3,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(DimensHelper.dimens_2),
            margin:  EdgeInsets.only(
              left: context.globalSize.width/DimensHelper.dimens_8,
              right: context.globalSize.width/DimensHelper.dimens_8,
              bottom: context.globalSize.width/DimensHelper.dimens_20,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
              color: ColorHelper.grey200,
            ),
            // elevation: 0.1,
            child: TabBar(
              onTap: (index) {
                setState(() => _selectedIndex = index);
              if (_selectedIndex == 0) {
                if (!_loadedUpcoming) {
                  _loadedUpcoming = true;
                  context.read<UpcomingChallengesCubit>().getUpcomingChallengesData();
                }
              } else if (_selectedIndex == 1) {
                if (!_loadedAvailable) {
                  _loadedAvailable = true;
                  context.read<ChallengesCubit>().getChallengesData();
                  // Also preload already joined IDs once for consistent button state
                  RestClient.getJoinChallenge().then((joined) {
                    final ids = (joined.data ?? [])
                        .map((e) => e.challengeId?.id)
                        .whereType<String>()
                        .toSet();
                    if (ids.isNotEmpty) {
                      setState(() { _joinedIds.addAll(ids); });
                    }
                  }).catchError((_){});
                }
              } else if (_selectedIndex == 2) {
                if (!_loadedJoined) {
                  _loadedJoined = true;
                  context.read<JoinChallengesCubit>().getJoinChallengesData();
                }
              }
              },
              // automaticIndicatorColorAdjustment: false,
              // controller: _tabController,
              padding: EdgeInsets.zero,
              labelPadding: EdgeInsets.zero,
              indicatorPadding: const EdgeInsets.all(DimensHelper.dimens_6),
              indicatorSize: TabBarIndicatorSize.tab,
              indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
                  color:ColorHelper.primaryColor),
              dividerColor: Colors.transparent,
              dividerHeight: 0.0,
              labelStyle: const TextStyle(color:  ColorHelper.whiteColor,
                  fontSize: FontHelper.size_14,
                  fontWeight: FontHelper.bold
              ),
              unselectedLabelStyle: const TextStyle(color: ColorHelper.greyIcon2Color,
                  fontSize: FontHelper.size_14,
                  fontWeight: FontHelper.bold
              ),

              tabs: const [
                Tab(text: 'Upcoming'),
                Tab(text: 'Available'),
                Tab(text: AppString.joined),
              ],
            ),
          ),

          Expanded(
            child: TabBarView(
              physics:const NeverScrollableScrollPhysics(),
              children: [
                buildUpcomingCards(context),
                buildAvailableCards(context),
                buildJoinCards(context)
              ],
            ),
          ),
        ],
      ),
    );
  }


  //------ Available challenges (previously New) ---------

  Widget buildAvailableCards(BuildContext context) {
    // context.read<ChallengesCubit>().getChallengesData();
    return
      BlocBuilder<ChallengesCubit, ChallengesState>(
        buildWhen: (previous, current) => current is! ChallengesInitial,
        builder: (context, state) {
          if (state is ChallengesLoading) {
            return commonBoxShimmer(
              scrollDirection: Axis.vertical,
              gapPadding: const EdgeInsets.all(DimensHelper.dimens_8),
              padding: const EdgeInsets.all(DimensHelper.dimens_40),
            );
          }
          else if (state is ChallengesError) {
            return const Center(child: Text("An error occurred while fetching data."));
          }
          else if (state is ChallengesLoaded) {
            return state.challengeModel.data?.length == 0 ?
            const Center(
                child: Text(AppString.noChallengeAt,
                    style: TextStyle(
                      color: ColorHelper.primaryColor,
                      fontSize: FontHelper.size_16,
                      fontWeight: FontHelper.bold,
                    ))) :
                  SingleChildScrollView(
              padding: const EdgeInsets.only(
                left: DimensHelper.dimens_20,
                right: DimensHelper.dimens_20,
                bottom: DimensHelper.dimens_20,
              ),
              child: ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount:state.challengeModel.data?.length??0,
                  separatorBuilder: (context, index) => const SizedBox(height: DimensHelper.dimens_14),
                  itemBuilder: (context, index) {
                    final challenge = state.challengeModel.data?[index];
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pushNamed(context, RouteName.challengeDetail, arguments: {"id": challenge?.id??"", "activeState" : ""}),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              _buildBannerImage(image: challenge?.image ?? ""),
                              _buildGradientOverlay(),
                              buildNewBannerContent(
                                  context,
                                  title: challenge?.title ?? "",
                                  days: challenge?.goals?.map((e) => e.goal ?? "").join(", ") ?? "",
                                  counts: challenge?.totalParticipants ?? 0,
                                  profileList: challenge?.userProfile ?? [],
                                  tags: challenge?.tag != null && challenge?.tag.isNotEmpty
                                      ? challenge?.tag[0].toUpperCase() + challenge?.tag.substring(1)
                                      : ""
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          right: 16,
                          bottom: 16,
                          child: Builder(builder: (context) {
                            final String id = challenge?.id ?? "";
                            final bool isJoining = _joiningIds.contains(id);
                            final bool isJoined = _joinedIds.contains(id);
                            return ElevatedButton(
                              onPressed: (isJoining || isJoined) ? null : () => _joinChallengeFromAvailable(id),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isJoined ? const Color(0xFF16a34a) : ColorHelper.primaryColor,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                              ),
                              child: isJoining
                                  ? SizedBox(width: 18, height: 18, child: cirProIndicator(2, color: Colors.white))
                                  : Text(
                                      isJoined ? AppString.joined : AppString.joinNow,
                                      style: const TextStyle(fontWeight: FontHelper.bold, fontSize: 13),
                                    ),
                            );
                          }),
                        ),
                      ],
                    );
                  }
              ),
            );
          }
          return const SizedBox();
        },
      );
  }



  //------ join challenges card data ---------

  Widget buildJoinCards(BuildContext context) {
    return
      BlocBuilder<JoinChallengesCubit, JoinChallengesState>(
        buildWhen: (previous, current) => current is! JoinChallengesInitial,
        builder: (context, state) {
          if (state is JoinChallengesLoading) {
            return commonBoxShimmer(
              scrollDirection: Axis.vertical,
              gapPadding: const EdgeInsets.all(DimensHelper.dimens_8),
              padding: const EdgeInsets.all(DimensHelper.dimens_40),
            );
          }
          else if (state is JoinChallengesError) {
            return const Center(
                child: Text("An error occurred while fetching data."));
          }
          else if (state is JoinChallengesLoaded) {
            return
              state.joinChallengeModel.data?.length == 0 ?
              const Center(
                  child: Text(AppString.noChallengeAt,
                      style: TextStyle(
                        color: ColorHelper.primaryColor,
                        fontSize: FontHelper.size_16,
                        fontWeight: FontHelper.bold,
                      ))) :
              SingleChildScrollView(
              padding: const EdgeInsets.only(
                  left: DimensHelper.dimens_20,
                  right: DimensHelper.dimens_20,
                  bottom: DimensHelper.dimens_20,
              ),
              child: ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount:state.joinChallengeModel.data?.length??0,
                  separatorBuilder: (context, index) => const SizedBox(height: DimensHelper.dimens_14),
                  itemBuilder: (context, index) {
                    final challenge = state.joinChallengeModel.data?[index];
                    return GestureDetector(
                        onTap: () => Navigator.pushNamed(
                            context, RouteName.challengeDetail,
                            arguments: {"id": challenge?.challengeId?.id??"", "activeState" : "joined"}),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                           _buildBannerImage(image: challenge?.challengeId?.image ?? ""),
                            _buildGradientOverlay(),
                            buildJoinedBannerContent(
                                context,
                                title: challenge?.challengeId?.title ?? "",
                                days: challenge?.challengeId?.goals?.map((e) => e.goal ?? "").join(", ") ?? "",
                                // days: challenge?.challengeId?.goal ?? "",
                                counts: challenge?.challengeId?.totalParticipants ?? 0,
                                profileList: challenge?.userProfile ?? []
                            ),
                            // buildBannerContent(context,title : data?.title??"", days : difference.inDays.toString()??""),
                          ],
                        )
                    );
                  }
              ),
            );
          }
          return const SizedBox();
        },
      );
  }


  //------ upcoming challenges card data ---------

  Widget buildUpcomingCards(BuildContext context) {
    return BlocBuilder<UpcomingChallengesCubit, UpcomingChallengesState>(
      buildWhen: (previous, current) => current is! UpcomingChallengesInitial,
      builder: (context, state) {
        if (state is UpcomingChallengesLoading) {
          return commonBoxShimmer(
            scrollDirection: Axis.vertical,
            gapPadding: const EdgeInsets.all(DimensHelper.dimens_8),
            padding: const EdgeInsets.all(DimensHelper.dimens_40),
          );
        } else if (state is UpcomingChallengesError) {
          return const Center(child: Text("An error occurred while fetching data."));
        } else if (state is UpcomingChallengesLoaded) {
          final items = state.upcomingChallengeModel.data ?? [];
          if (items.isEmpty) {
            return const Center(
                child: Text(AppString.noChallengeAt,
                    style: TextStyle(
                      color: ColorHelper.primaryColor,
                      fontSize: FontHelper.size_16,
                      fontWeight: FontHelper.bold,
                    )));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.only(
              left: DimensHelper.dimens_20,
              right: DimensHelper.dimens_20,
              bottom: DimensHelper.dimens_20,
            ),
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length,
              separatorBuilder: (context, index) => const SizedBox(height: DimensHelper.dimens_14),
              itemBuilder: (context, index) {
                final ch = items[index];
                final start = ch.startDate;
                String formatted = '';
                if (start != null && start.isNotEmpty) {
                  try {
                    formatted = DateFormat('d MMM yyyy').format(DateTime.parse(start));
                  } catch (_) {}
                }

                return Stack(
                  alignment: Alignment.center,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, RouteName.challengeDetail, arguments: {"id": ch.id??"", "activeState" : ""}),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          _buildBannerImage(image: ch.image ?? ""),
                          _buildGradientOverlay(),
                          buildNewBannerContent(
                            context,
                            title: ch.title ?? "",
                            days: ch.goals?.map((e) => e.goal ?? "").join(", ") ?? "",
                            counts: ch.totalParticipants ?? 0,
                            profileList: null,
                            tags: "",
                          ),
                        ],
                      ),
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
                );
              },
            ),
          );
        }
        return const SizedBox();
      },
    );
  }



  //-----comman image widgets----------

  Widget _buildBannerImage({String? image}) {
    return customNetworkImage(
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
    );
  }


  //-----gradient card back color overlay support------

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

}




