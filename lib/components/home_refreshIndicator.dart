import 'package:centavizers/cubits/target_goal/target_goal_cubit.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

class CustomRefreshLoader extends StatefulWidget {
  final Widget child;

  const CustomRefreshLoader({required this.child, super.key});

  @override
  _CustomRefreshLoaderState createState() => _CustomRefreshLoaderState();
}

class _CustomRefreshLoaderState extends State<CustomRefreshLoader> {
  bool isRefreshing = false;
  bool isButtonVal = false;

  handleRefresh() async {
    setState((){isRefreshing = true;});
    WidgetsBinding.instance.addPostFrameCallback((value) {
      context.read<TotalNotifyCountCubit>().totalNotifyCount();
      context.read<UpcomingChallengesCubit>().getUpcomingChallengesData();
      context.read<LastApiCallCubit>().makeApiCall();
      context.read<TargetGoalCubit>().targetedGoal();
      context.read<NearByRewardCubit>().getNearByRewardData();
    });
      if(Platform.isIOS){
        context.read<HealthCubit>().fetchCurrentMonthData(context);
      }else if(Platform.isAndroid){
        if (StorageHelper().getGoogleToken().isNotEmpty) {
          setState(() {isButtonVal = true;});
          fetchFitnessData(context).then((value){
            setState(() {isButtonVal = false;});
            WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
              context.read<GetHealthDateCubit>().getHealthDate(showLoader : true);
              context.read<GraphCubit>().getWeekGraph(typeMode: "week");
              context.read<BarChartCubit>().getBarChart(startDate: minDate.toString(), endDate: maxDate.toString());
            });
          });
        }
        else{
          toastMessage(AppString.pleaseSignUpWithGoogle);
        }
      }
      else {
        toastMessage("Please check unsupported platform!");
      }
    await Future.delayed(const Duration(seconds: 2));
    setState(() => isRefreshing = false);
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh:() =>  handleRefresh(),
      child: SingleChildScrollView(
        child: Column(
          children: [
            if (isRefreshing)
              Container(
                color: ColorHelper.primaryColor,
                height: DimensHelper.dimens_60,
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CupertinoActivityIndicator(color: ColorHelper.secondaryColor),
                    SizedBox(width: DimensHelper.dimens_10),
                    Text(AppString.syncYourData,style: TextStyle(color: ColorHelper.whiteColor)),
                  ],
                ),
              ),
            widget.child, // Existing content
          ],
        ),
      ),
    );
  }
}

