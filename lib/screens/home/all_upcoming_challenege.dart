import 'package:centavizers/models/home_model/home_banners.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

class AllChallengesPage extends StatelessWidget {
  const AllChallengesPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
       appBar:  AppBar(
          leading: const BackButtonWidget(),
          title: const  Text(AppString.allUpcomingChallenges, style: TextStyle(color: ColorHelper.primaryColor,
              fontSize: FontHelper.size_22, fontWeight: FontHelper.bold))),
      body: BlocBuilder<UpcomingChallengesCubit, UpcomingChallengesState>(
        builder: (context, state) {
          if (state is UpcomingChallengesLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is UpcomingChallengesError) {
            return const Center(child: Text("Something went wrong!"));
          }

          if (state is UpcomingChallengesLoaded) {
            final challenges = state.upcomingChallengeModel.data ?? [];

            return ListView.separated(
              shrinkWrap: true,
              padding: const EdgeInsets.all(16),
              itemCount: challenges.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final challenge = challenges[index];
                final tags = (challenge.tag.isNotEmpty
                    ? challenge.tag[0].toUpperCase() + challenge.tag.substring(1)
                    : "") ??
                    "";

                return GestureDetector(
                  onTap: () => Navigator.pushNamed(
                    context,
                    RouteName.challengeDetail,
                    arguments: {
                      "id": challenge.id ?? "",
                      "activeState": "",
                    },
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      _buildBannerImage(image: challenge.image ?? ""),
                      _buildGradientOverlay(),
                      buildBannerContent(
                        context,
                        title: challenge.title ?? "No Title",
                        days: challenge.goals?.map((e) => e.goal ?? "").join(", ") ?? "",
                        counts: challenge.totalParticipants ?? 0,
                        profileList: challenge.userProfile ?? [],
                        tags: tags,
                      ),
                    ],
                  ),
                );
              },
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}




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



