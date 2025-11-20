import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BatGraphView extends StatefulWidget {
  const BatGraphView({super.key});

  @override
  State<BatGraphView> createState() => _BatGraphViewState();
}


final now = DateTime.now();
final DateTime maxDate = DateTime(now.year, now.month, now.day);
final DateTime minDate = DateTime(now.year - 1, now.month, now.day);


class _BatGraphViewState extends State<BatGraphView> {
  late ScrollController _scrollController;
  int touchedIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<BarChartCubit>().getBarChart(startDate: minDate.toString(), endDate: maxDate.toString());
    });
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToIndex(int index) {
    double itemWidth = DimensHelper.dimens_80;
    double offset = index * itemWidth; // Calculate the offset for the selected index

    _scrollController.animateTo(
      offset,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  num totalCalories = 0;
  num clickValue = 0;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BarChartCubit, BarChartState>(
      builder: (context, state) {

      if (state is BarChartLoading) {return fixSizeLoader();}
      else if (state is BarChartError) {
        return const Text("Something went wrong");
      }
      else if (state is BarChartLoaded) {
        final barData = state.barCharModel.data ?? [];
         totalCalories = barData.fold(0, (sum, item) => sum + item.calories);

        // double maxSteps = barData.map((day) => double.parse(day.steps?.toString() ?? '0')).reduce((a, b) => a > b ? a : b);
        // double stepInterval = (maxSteps / 5).ceilToDouble();
        // String totalSteps = barData.map((value) => int.parse(value.steps?.toString() ?? '0')).reduce((a, b) => a + b).toStringAsFixed(2);

        // Get day labels
        // List<String> days = barData.map((day) => getDayLabel(day.date?.toUpperCase() ?? '')).toList();

        return
          barData.isEmpty ?
          _buildBarDataNotFound():
          Container(
            height: 340,
            // height: 2.h,
            // width: stepData.length * DimensHelper.dimens_80,
            // padding: const EdgeInsets.symmetric(
            //   horizontal: DimensHelper.dimens_30,
            //   vertical: DimensHelper.dimens_20,
            // ),

            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(DimensHelper.dimens_14),
                border: Border.all(color: ColorHelper.grey300)
            ),


            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: DimensHelper.dimens_30,
                    vertical: DimensHelper.dimens_20,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: DimensHelper.dimens_20,
                            backgroundColor: ColorHelper.primaryColor,
                            child: IconButton(icon: const Icon(Icons.calendar_month_rounded, color: ColorHelper.bgColor),
                                onPressed: () {
                                  pickDateRange(context: context, minDate: minDate, maxDate: maxDate).then((val) {
                                    if (val["start_date"]!.isNotEmpty && val["end_date"]!.isNotEmpty) {
                                      context.read<BarChartCubit>().getBarChart(startDate: val['start_date'], endDate: val['end_date']);
                                    }
                                  });
                                }),
                          ),

                          const SizedBox(width: DimensHelper.dimens_20),

                          simpleTextStack(
                              topText: AppString.calories,
                              bottomText: totalCalories.toStringAsFixed(2)??""
                          ),
                        ],
                      ),

                      Container(
                        padding: const EdgeInsets.all(DimensHelper.dimens_6),
                        decoration: BoxDecoration(
                          color: ColorHelper.primaryColor,
                          borderRadius: BorderRadius.circular(DimensHelper.dimens_10),
                        ),
                        child: Text(
                          clickValue != null ? clickValue.toStringAsFixed(0) : "-",
                          style:  const TextStyle(
                            color: ColorHelper.whiteColor,
                            fontSize: FontHelper.size_14,
                            fontWeight: FontHelper.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const Divider(thickness: 0.5, height: DimensHelper.dimens_30),

                Flexible(
                  child: Scrollbar(
                    thumbVisibility: true,
                    trackVisibility: true,
                    controller: _scrollController,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      controller: _scrollController,
                      child: Container(
                        height: 300,
                        width: barData.length * DimensHelper.dimens_80,
                        padding: const EdgeInsets.symmetric(
                          horizontal: DimensHelper.dimens_50,
                          vertical: DimensHelper.dimens_10,
                        ),

                        child: LineChart(
                          LineChartData(
                            titlesData: FlTitlesData(
                              bottomTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  interval: 1,
                                  showTitles: true,
                                  reservedSize: DimensHelper.dimens_80,
                                  getTitlesWidget: (value, meta) {
                                    final isSelected = touchedIndex == value.toInt();
                                    if (value.toInt() >= 0 && value.toInt() < barData.length) {
                                      DateTime date = DateTime.parse(barData[value.toInt()].date);
                                      String formattedDate = DateFormat("dd - MMM").format(date);
                                      return GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            touchedIndex = value.toInt(); // Update selected index
                                          });
                                          _scrollToIndex(value.toInt()); // Scroll to the clicked chip
                                        },
                                        child: Chip(
                                          padding: const EdgeInsets.symmetric(horizontal: 0),
                                          labelPadding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_8),
                                          backgroundColor: isSelected
                                              ? ColorHelper.primaryColor
                                              : ColorHelper.whiteColor,
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DimensHelper.dimens_50)),
                                          label: Text(
                                            formattedDate,
                                            style: TextStyle(
                                              color: isSelected ? ColorHelper.whiteColor : ColorHelper.greyIcon2Color,
                                              fontSize: FontHelper.size_12,
                                              fontWeight: FontHelper.medium,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      );
                                    }
                                    return const Text('');
                                  },
                                ),
                              ),
                              leftTitles: const AxisTitles(
                                sideTitles: SideTitles(showTitles: false, reservedSize: 40),
                              ),
                              topTitles: const AxisTitles(
                                sideTitles: SideTitles(showTitles: false),
                              ),
                              rightTitles: const AxisTitles(
                                sideTitles: SideTitles(showTitles: false),
                              ),
                            ),
                            minX: 0,
                            maxX: barData.length.toDouble() - 1,
                            minY: 0,
                            lineBarsData: [
                              LineChartBarData(
                                spots: barData.asMap().entries.map((entry) {
                                  return FlSpot(
                                    entry.key.toDouble(),
                                    double.parse(entry.value.calories.toString()??""),
                                    // double.parse(entry.value.steps.toString()??""),
                                  );
                                }).toList(),
                                shadow: const Shadow(color: ColorHelper.blackColor),
                                isCurved: true,
                                color: ColorHelper.primaryColor,
                                dotData: const FlDotData(show: true),
                                belowBarData: BarAreaData(
                                  show: true,
                                  gradient: LinearGradient(
                                    colors: [
                                      ColorHelper.primaryColor.withOpacity(0.3),
                                      Colors.transparent,
                                    ],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                  ),
                                ),
                              ),
                            ],
                            borderData: FlBorderData(show: false),
                            gridData: const FlGridData(show: false),
                            lineTouchData: LineTouchData(
                              touchTooltipData: LineTouchTooltipData(
                                // showOnTopOfTheChartBoxArea: true,
                                getTooltipColor: (group) => Colors.white,
                                tooltipBorder: const BorderSide(color: ColorHelper.grey300),
                                tooltipRoundedRadius: 8,
                                tooltipPadding: const EdgeInsets.all(DimensHelper.dimens_4),
                              ),
                              touchCallback: (FlTouchEvent event, LineTouchResponse? touchResponse) {
                                if (touchResponse != null && touchResponse.lineBarSpots != null) {
                                  setState(() {
                                    touchedIndex = touchResponse.lineBarSpots!.first.x.toInt();
                                    clickValue = touchResponse.lineBarSpots!.first.y.toInt();
                                  });
                                  _scrollToIndex(touchedIndex); // Scroll when chart is touched
                                }


                                // if (touchResponse != null && touchResponse.lineBarSpots != null) {
                                //   // setState(() {
                                //   touchedIndex = touchResponse.lineBarSpots!.first.x.toInt();
                                // });
                                // }
                              },
                              handleBuiltInTouches: true,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
      }
      return const SizedBox();
      }
    );

  }

  //----data found-----

  Widget _buildBarDataFound(){
    return const SizedBox();
  }


  //---not found----
  Widget _buildBarDataNotFound(){
    return Container(
      height: 340,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(DimensHelper.dimens_14),
          border: Border.all(color: ColorHelper.grey300)
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: DimensHelper.dimens_30,
              vertical: DimensHelper.dimens_20,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: DimensHelper.dimens_20,
                  backgroundColor: ColorHelper.primaryColor,
                  child: IconButton(icon: const Icon(Icons.calendar_month_rounded, color: ColorHelper.bgColor),
                      onPressed: () {
                        pickDateRange(context: context, minDate: minDate, maxDate: maxDate).then((val) {
                          if (val["start_date"]!.isNotEmpty && val["end_date"]!.isNotEmpty) {
                            context.read<BarChartCubit>().getBarChart(startDate: val['start_date'], endDate: val['end_date']);
                          }
                        });
                      }),
                ),

                const SizedBox(width: DimensHelper.dimens_20),

                simpleTextStack(
                    topText: AppString.calories,
                    bottomText: "0"
                ),


              ],
            ),
          ),

          const Divider(thickness: 0.5, height: DimensHelper.dimens_30),
          const Text(AppString.noDataFound,
              style: TextStyle(
                color: ColorHelper.primaryColor,
                fontSize: FontHelper.size_16,
                fontWeight: FontHelper.bold,
              )),
        ],
      ),
    );
  }


}

