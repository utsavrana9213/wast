import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class WeeklyBarChart extends StatelessWidget {
  const WeeklyBarChart({super.key});

  String getDayLabel(String? timestamp) {
    DateTime dateTime = DateTime.parse(timestamp??"");
    return DateFormat('EEE').format(dateTime).toUpperCase();
  }

  @override

  Widget build(BuildContext context) {
    return BlocBuilder<GraphCubit, GraphState>(
      builder: (context, state) {
        if (state is GraphLoading) {  return const Center(child: CircularProgressIndicator());}
        else if (state is GraphError) {
          return const Text("Something went wrong");
        }
        else if (state is GraphLoaded) {
          final formattedWeeklyData = state.graphModel.data ?? [];

          if (formattedWeeklyData.isEmpty) {
            return const Center(
            child: Text(AppString.noDataFound,
                style: TextStyle(
                  color: ColorHelper.primaryColor,
                  fontSize: FontHelper.size_16,
                  fontWeight: FontHelper.bold)));
          }
          double maxSteps = formattedWeeklyData.map((day) => double.parse(day.steps?.toString() ?? '0')).reduce((a, b) => a > b ? a : b);
          // double stepInterval = (maxSteps / 5).ceilToDouble();
          double stepInterval = maxSteps > 0 ? (maxSteps / 5).ceilToDouble() : 1.0;
          String totalSteps = formattedWeeklyData.map((value) => int.parse(value.steps?.toString() ?? '0')).reduce((a, b) => a + b).toStringAsFixed(2);

          // Get day labels
          List<String> days = formattedWeeklyData.map((day) => getDayLabel(day.date?.toUpperCase() ?? '')).toList();

          return
            formattedWeeklyData.length == 0
            // ||  (maxSteps.toString() == '0.0' && stepInterval.toString() == '0.0')
                ? const Center(
                  child:  Text(AppString.noDataFound,
                  style: TextStyle(
                    color: ColorHelper.primaryColor,
                    fontSize: FontHelper.size_16,
                    fontWeight: FontHelper.bold,
                  )),
                ):
            Padding(
            padding: const EdgeInsets.only(
                left: DimensHelper.dimens_10, right: DimensHelper.dimens_10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.only(bottom: DimensHelper.dimens_40),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      simpleTextStack(
                        topText: AppString.thisWeek,
                        bottomText: "$totalSteps Steps",
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          circleText(title: AppString.steps),
                          circleText(
                            color: ColorHelper.secondaryColor,
                            title: AppString.calorie,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: BarChart(
                    BarChartData(
                      alignment: BarChartAlignment.spaceAround,
                      maxY: maxSteps,
                      barGroups: List.generate(formattedWeeklyData.length, (index) {
                        return BarChartGroupData(
                          x: index,
                          barRods: [
                            BarChartRodData(
                              toY: double.parse(
                                  formattedWeeklyData[index].distanceKm?.toString() ?? '0'),
                              color: ColorHelper.secondaryColor,
                              width: DimensHelper.dimens_12,
                            ),
                            // BarChartRodData(
                            //   toY: double.parse(
                            //       formattedWeeklyData[index].calories?.toString() ?? '0'),
                            //   color: ColorHelper.secondaryColor,
                            //   width: DimensHelper.dimens_12,
                            // ),
                            BarChartRodData(
                              toY: double.parse(
                                  formattedWeeklyData[index].steps?.toString() ?? '0'),
                              color: ColorHelper.primaryColor,
                              width: DimensHelper.dimens_12,
                            ),
                          ],
                          barsSpace: 3,
                        );
                      }),
                      titlesData: FlTitlesData(
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            // showTitles: maxSteps > 0,
                            reservedSize: 40,
                            interval: stepInterval,
                            getTitlesWidget: (value, meta) {
                              return Text(
                                value.toInt().toString(),
                                style: const TextStyle(
                                    fontSize: 12, fontWeight: FontWeight.bold),
                              );
                            },
                          ),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) {
                              int index = value.toInt();
                              if (index >= 0 && index < days.length) {
                                return Text(
                                  days[index],
                                  style: const TextStyle(
                                      fontSize: 12, fontWeight: FontWeight.bold),
                                );
                              }
                              return const SizedBox();
                            },
                          ),
                        ),
                        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      ),
                      borderData: FlBorderData(show: false),
                      gridData: const FlGridData(show: true),
                      barTouchData: BarTouchData(
                        touchTooltipData: BarTouchTooltipData(
                          getTooltipColor: (group) => Colors.white,
                          tooltipBorder: const BorderSide(color: ColorHelper.grey300),
                          tooltipRoundedRadius: 8,
                          tooltipPadding: const EdgeInsets.all(DimensHelper.dimens_4),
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
      },
    );
  }
}