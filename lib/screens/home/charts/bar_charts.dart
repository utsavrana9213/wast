import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

class TabBarViewUi extends StatefulWidget {
  const TabBarViewUi({super.key});

  @override
  State<TabBarViewUi> createState() => _TabBarViewUiState();
}

class _TabBarViewUiState extends State<TabBarViewUi> {
  int _selectedIndex = 0;
  var totalSteps ="0";
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<GraphCubit>().getWeekGraph(typeMode: "week");
    });
    super.initState();
  }



  @override
  Widget build(BuildContext context) {
    return Container(
      height: 380,
      padding: const EdgeInsets.all(DimensHelper.dimens_10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(DimensHelper.dimens_14),
          border: Border.all(color: ColorHelper.grey300)
      ),
      child: DefaultTabController(
        length: 3,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(DimensHelper.dimens_4),
              margin: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
                color: ColorHelper.grey200,
              ),
              // elevation: 0.1,
              child: TabBar(
                onTap: (index) {
                  setState(() => _selectedIndex = index);
                  if (_selectedIndex == 0) {
                    context.read<GraphCubit>().getWeekGraph(typeMode: "week");
                  } else if (_selectedIndex == 1) {
                    context.read<GraphCubit>().getWeekGraph(typeMode: "month");
                  } else if (_selectedIndex == 2) {
                    context.read<GraphCubit>().getWeekGraph(typeMode: "year");
                  }
                },
                // automaticIndicatorColorAdjustment: false,
                padding: EdgeInsets.zero,
                labelPadding: EdgeInsets.zero,
                indicatorPadding: const EdgeInsets.all(DimensHelper.dimens_6),
                indicatorSize: TabBarIndicatorSize.tab,
                indicator: BoxDecoration(
                    borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
                    color: ColorHelper.primaryColor),
                dividerColor: Colors.transparent,
                dividerHeight: 0.0,
                labelStyle: const TextStyle(color: ColorHelper.whiteColor,
                    fontSize: FontHelper.size_14,
                    fontWeight: FontHelper.bold
                ),
                unselectedLabelStyle: const TextStyle(color: ColorHelper.greyIcon2Color,
                    fontSize: FontHelper.size_14,
                    fontWeight: FontHelper.bold
                ),

                tabs: const [
                  Tab(text: AppString.weekly),
                  Tab(text: AppString.month),
                  Tab(text: AppString.year)
                ],
              ),
            ),
            // Container(
            //   color: Colors.white,
            //   padding: const EdgeInsets.all(8.0),
            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //     children: [
            //       simpleTextStack(topText: AppString.thisWeek),
            //       simpleTextStack(topText: AppString.thisWeek,bottomText:'0.0 Dist'),
            //       // simpleTextStack(topText: AppString.thisWeek, bottomText: "${context.read<GraphCubit>().formattedData.map((value) => int.parse
            //       //   (value.steps.toString()??'0')).reduce((a, b) => a + b).toStringAsFixed(2)} Steps"),
            //       // simpleTextStack(topText: AppString.thisWeek, bottomText: "${context.read<GraphCubit>().formattedData.map((value) => int.parse
            //       //   (value.steps.toString()??'0')).reduce((a, b) => a + b).toStringAsFixed(2)} Steps"),
            //       // simpleTextStack(topText: AppString.thisWeek, bottomText: "${context.read<GraphCubit>().formattedData.map((value) => double.parse(value.distanceKm.toString()??'0')).reduce((a, b) => a + b).toStringAsFixed(2)} Dist"),
            //       Column(
            //         crossAxisAlignment: CrossAxisAlignment.start,
            //         children: [
            //           circleText(title: AppString.steps),
            //           circleText(color: ColorHelper.secondaryColor,
            //               title: AppString.calorie),
            //
            //         ],
            //       ),
            //       // simpleTextStack(),
            //     ],
            //   ),
            // ),

            const Expanded(
              child: TabBarView(
                physics: NeverScrollableScrollPhysics(),
                children: [
                  WeeklyBarChart(),
                  MonthlyBarChart(),
                  YearlyBarChart()
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

}









Widget simpleTextStack({
  String topText = AppString.lastWeek,
  String bottomText = '0 Steps',
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        topText,
        style: const TextStyle(
          color: ColorHelper.greyIcon2Color,
          fontSize: FontHelper.size_12,
          fontWeight: FontHelper.medium,
        ),
      ),
      Text(
        bottomText,
        style: const TextStyle(
          color: ColorHelper.primaryColor,
          fontSize: FontHelper.size_14,
          fontWeight: FontHelper.bold,
        ),
      ),
    ],
  );
}


Widget rowText(title) {
  return Text(title ?? 0,
      textAlign: TextAlign.start,
      style: const TextStyle(
          color: ColorHelper.greyIcon2Color,
          fontSize: FontHelper.size_12,
          fontWeight: FontHelper.medium,
          height: DimensHelper.dimens_2
      ));
}


Widget circleText({color, title}) {
  return Row(
    children: [
      CircleAvatar(
        backgroundColor: color ?? ColorHelper.primaryColor,
        radius: DimensHelper.dimens_6,
      ),
      const SizedBox(width: DimensHelper.dimens_6),
      rowText(title ?? "")

    ],
  );
}