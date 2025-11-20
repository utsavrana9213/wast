import 'package:centavizers/components/show_image_dialog.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:math' as math;


class ChallengeDetail extends StatefulWidget {
  final sId;
  final String? activeState;

  const ChallengeDetail({super.key, this.sId, this.activeState});

  @override
  State<ChallengeDetail> createState() => _ChallengeDetailState();
}

class _ChallengeDetailState extends State<ChallengeDetail> {

  var start = "";
  var end = "";


  DateTime? startDate;
  DateTime? endDate;
  String formattedStartDate = '';
  String formattedEndDate = '';
  bool _isJoined = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    context.read<ChallengesDetailsCubit>().getChallengesDetailsData(sId: widget.sId);
    // Initialize joined state from navigation context
    _isJoined = (widget.activeState == "joined");
  }


  final ScrollController _horizontalScrollController = ScrollController();

  @override
  void dispose() {
    _horizontalScrollController.dispose();
    super.dispose();
  }

  DateTime now = DateTime.now();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: ColorHelper.whiteColor,
          leading: const BackButtonWidget(),
          title: const Text(AppString.challengeDetail, style: TextStyle(color: ColorHelper.primaryColor,
              fontSize: FontHelper.size_22, fontWeight: FontHelper.bold),),
          actions: [
            Transform(
              alignment: Alignment.center,
              transform: Matrix4.rotationY(math.pi),
              child: BackButtonWidget(
                icon: CupertinoIcons.reply,
                onPress: () =>
                    shareCommanWidget(
                      context: context,
                      shareText: "${ApiConstant.deepLinkBaseUri}/challenge/${widget.sId ?? ""}",
                      // shareText: "${ApiConstant.deepLinkBaseUri}/challenge?id=${widget.sId ?? ""}",
                      subject: 'Join me in the Miles To Go Challenge!',
                    ),
              ),
            ),
          ],
        ),
        body: MultiBlocListener(
          listeners: [
            BlocListener<JoinNewChallengesCubit, JoinNewChallengesState>(
              listener: (context, state) {
                if (state is JoinNewChallengesLoaded) {
                  setState(() { _isJoined = true; });
                }
              },
            ),
          ],
          child: BlocBuilder<ChallengesDetailsCubit, ChallengesDetailsState>(
          builder: (context, state) {
            if (state is ChallengesDetailsLoading) {
              return const Center(
                child: CircularProgressIndicator(color: ColorHelper.primaryColor),
              );
            }
            else if (state is ChallengesDetailsError) {
              return const Center(
                  child: Text("Error loading challenge details",
                      style: TextStyle(
                        color: ColorHelper.primaryColor,
                        fontSize: FontHelper.size_16,
                        fontWeight: FontHelper.bold,
                      )));
            }
            else if (state is ChallengesDetailsLoaded) {
              var challenge = state.getChallengeDetailsModel;
              if (challenge.data != null) {
                start = challenge.data?.startDate.toString() ?? "";
                end = challenge.data?.endDate.toString() ?? "";


                if (start.isNotEmpty && end.isNotEmpty) {
                  startDate = DateTime.tryParse(start);
                  endDate = DateTime.tryParse(end);


                  if (startDate != null && endDate != null) {
                    formattedStartDate = DateFormat('dd MMM').format(startDate!);
                    formattedEndDate = DateFormat('dd MMM').format(endDate!);
                  }
                }
              }
              else {
                return const Center(
                  child: Text(AppString.noDataFound,
                      style: TextStyle(
                        color: ColorHelper.primaryColor,
                        fontSize: FontHelper.size_16,
                        fontWeight: FontHelper.bold,
                      )),
                );
              }

              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () {
                        showImageBottomSheet(context, '${challenge.data?.image ?? ""}');
                        // showImageDialog(context, '${ApiConstant.imagePath}${challenge.data?.image??""}');
                        // Navigator.pushNamed(context, RouteName.fullScreenImagePage, arguments: '${ApiConstant.imagePath}${challenge.data?.image??""}');
                      },
                      child: customNetworkImage(
                        imgUrl: '${challenge.data?.image ?? ""}',
                        // imgUrl: '${ApiConstant.imagePath}${challenge.data?.image??""}',
                        fit: BoxFit.fill,
                        radius: 0.0,
                        height: context.globalSize.height / DimensHelper.dimens_4,
                        width: double.maxFinite,
                        loadingWidget: imageLoadingEffect(
                          decoration: BoxDecoration(
                            color: ColorHelper.whiteColor,
                            borderRadius: BorderRadius.circular(DimensHelper.dimens_14),
                          ),
                        ),
                      ),
                    ),

                    //---------

                    endDate != null && endDate!.isBefore(now)
                        ? const SizedBox()
                        : CountdownTimer(
                      startDate: startDate != null ? DateTime.parse(startDate.toString()) : DateTime.now(),
                      endDate: startDate != null ? DateTime.parse(endDate.toString()) : DateTime.now(),
                    ),

                    //---------

                    Padding(
                      padding: const EdgeInsets.all(DimensHelper.dimens_20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            challenge.data?.title ?? "",
                            style: const TextStyle(
                              fontSize: DimensHelper.dimens_14,
                              color: ColorHelper.blackColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: DimensHelper.dimens_10),
                          Text(
                            challenge.data?.description ?? "",
                            style: const TextStyle(
                              color: ColorHelper.greyColor,
                              fontWeight: FontHelper.regular,
                              fontSize: FontHelper.size_14,
                            ),
                          ),


                          challenge.data?.goals?.length == 0
                              ? const SizedBox(height: DimensHelper.dimens_20)
                              : SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            controller: _horizontalScrollController,
                            child: Container(
                              padding: const EdgeInsets.all(DimensHelper.dimens_16),
                              margin: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_20),
                              decoration: BoxDecoration(
                                color: ColorHelper.whiteColor,
                                borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
                                border: Border.all(color: ColorHelper.grey300),
                                boxShadow: [
                                  BoxShadow(
                                    color: ColorHelper.greyColor.withOpacity(0.15),
                                    blurRadius: 4,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Table(
                                border: const TableBorder(
                                  horizontalInside: BorderSide(color: ColorHelper.grey300),
                                ),
                                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                                columnWidths: const {
                                  0: FixedColumnWidth(DimensHelper.dimens_100),
                                  1: FixedColumnWidth(DimensHelper.dimens_100),
                                  2: FixedColumnWidth(DimensHelper.dimens_100),
                                  3: FixedColumnWidth(DimensHelper.dimens_100),
                                  // 4: FixedColumnWidth(DimensHelper.dimens_160),
                                  4: FixedColumnWidth(DimensHelper.dimens_160),
                                  // 4: FixedColumnWidth(160),
                                },
                                children: [
                                  TableRow(
                                    decoration: BoxDecoration(
                                      color: ColorHelper.primaryColor.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
                                      border: const Border(bottom: BorderSide(color: ColorHelper.grey300)),
                                    ),
                                    children: [
                                      _buildTableHeader(AppString.goal),
                                      _buildTableHeader(AppString.target),
                                      _buildTableHeader(AppString.goalType),
                                      _buildTableHeader(AppString.participants),
                                      // _buildTableHeader(AppString.endsIn),
                                      _buildTableHeader(AppString.duration),
                                    ],
                                  ),

                                  ...List<TableRow>.generate(
                                    challenge.data?.goals?.length ?? 0,
                                        (index) {
                                      final goal = challenge.data!.goals![index];

                                      return TableRow(
                                        decoration: BoxDecoration(
                                          color: ColorHelper.primaryColor.withOpacity(0.04),
                                          borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
                                        ),
                                        children: [
                                          _buildTableCell(goal.goal ?? ""),
                                          _buildTableCell(goal.target.toString() ?? ""),
                                          _buildTableCell(goal.goalType ?? ""),
                                          _buildTableCell(challenge.data?.totalParticipants.toString() ?? ""),
                                          // CountdownTimer(
                                          //   startDate: startDate != null ? DateTime.parse(startDate.toString()) : DateTime.now(),
                                          //   endDate: startDate != null ? DateTime.parse(endDate.toString()) : DateTime.now(),
                                          // ),

                                          // _buildTableCell("${endDate?.difference(startDate!).inDays.toString() ?? ""} Days"),
                                          _buildTableCell('$formattedStartDate - $formattedEndDate'),
                                        ],
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),


                          // const SizedBox(height: DimensHelper.dimens_10),

                          const Text(
                            AppString.challengeDetails,
                            style: TextStyle(
                              fontSize: DimensHelper.dimens_14,
                              color: ColorHelper.blackColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: DimensHelper.dimens_10),
                          Text(
                            challenge.data?.challengeDetails ?? "",
                            style: const TextStyle(
                              color: ColorHelper.greyColor,
                              fontWeight: FontHelper.regular,
                              fontSize: FontHelper.size_14,
                            ),
                          ),
                          // const SizedBox(height: DimensHelper.dimens_20),
                          // const Text(AppString.rewards,
                          //   style:  TextStyle(
                          //     fontSize: DimensHelper.dimens_14,
                          //     color: ColorHelper.blackColor,
                          //     fontWeight: FontWeight.bold,
                          //   ),
                          // ),
                          const SizedBox(height: DimensHelper.dimens_20),

                          RewardsList(rewardData: challenge.data),

                          // const SizedBox(height: DimensHelper.dimens_80),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            } else {
              return const SizedBox();
              // Center(child: Text("No data available"));
            }
          },
        ),
        ),
      bottomNavigationBar: BlocBuilder<ChallengesDetailsCubit, ChallengesDetailsState>(
          builder: (context, state) {
            if (state is ChallengesDetailsLoaded) {
              var challenge = state.getChallengeDetailsModel;
              return  joinChallengeButton(
                  context,
                  id: challenge.data?.sId ?? "",
                  status: challenge.data?.status.toString() ?? "",
                );
            }
            return const SizedBox();
          }
      ),

    );
  }


  Widget joinChallengeButton(context, {id, status}) {
    return BlocBuilder<JoinNewChallengesCubit, JoinNewChallengesState>(
        builder: (context, state) {
          if (state is JoinNewChallengesLoaded) {
            WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
              context.read<ChallengesCubit>().getChallengesData();
            });
          }
          final bool isLoading = state is JoinNewChallengesLoading;
          final bool canJoin = status == "ongoing" && !_isJoined && !isLoading;
          return CommonButton(
            onPress: canJoin
                ? () { context.read<JoinNewChallengesCubit>().getJoinNewChallengesData(id: id); }
                : () {},
            bgColor: _isJoined ? const Color(0xFF16a34a) : (status != "ongoing" ? ColorHelper.grey400 : ColorHelper.primaryColor),
            buttonMargin: EdgeInsets.symmetric(
                horizontal: context.globalSize.width / DimensHelper.dimens_20,
                vertical: context.globalSize.height / DimensHelper.dimens_30
            ),
            child: isLoading
                ? loadingButton()
                : Text(
                    _isJoined
                        ? AppString.joined
                        : (status != "ongoing" ? AppString.soonStart : AppString.joinChallenge),
                    style: const TextStyle(color: ColorHelper.whiteColor,
                        fontSize: FontHelper.size_18,
                        fontWeight: FontHelper.bold)),
          );
        }
    );
  }

}


Widget _buildDataColumn({title, subTitle}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title ?? "",
          style: const TextStyle(
              color: ColorHelper.greyColor,
              fontWeight: FontHelper.regular,
              fontSize: FontHelper.size_14)
      ),
      Text(subTitle ?? "",
          style: const TextStyle(
              color: ColorHelper.primaryColor,
              fontWeight: FontHelper.regular,
              fontSize: FontHelper.size_14)
      ),
    ],
  );
}


shareCommanWidget({required BuildContext context, String? shareText, subject}) {
  Share.share(
    shareText ?? "",
    subject: subject ?? '',
  );
}

Widget _buildTableHeader(String title) {
  return Padding(
    padding: const EdgeInsets.all(DimensHelper.dimens_16),
    // padding: const EdgeInsets.only(bottom: DimensHelper.dimens_16),
    child: Text(
      title,
      style: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: DimensHelper.dimens_14,
        color: ColorHelper.primaryColor,
        // height: DimensHelper.dimens_2
      ),
      textAlign: TextAlign.start,
    ),
  );
}

Widget _buildTableCell(String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_16),
    child: Text(
      value,
      style: const TextStyle(
          color: ColorHelper.greyColor,
          fontWeight: FontHelper.regular,
          height: DimensHelper.dimens_4,
          fontSize: FontHelper.size_14),
      textAlign: TextAlign.start,
    ),
  );
}


