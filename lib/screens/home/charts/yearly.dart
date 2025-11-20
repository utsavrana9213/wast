import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class YearlyBarChart extends StatelessWidget {
  String getDayLabel(String? timestamp) {
    DateTime dateTime = DateTime.parse(timestamp??"");
    return '${DateFormat('dd').format(dateTime)}-${DateFormat('EEE').format(dateTime).toUpperCase()}';
  }

  const YearlyBarChart({super.key});

  @override
  Widget build(BuildContext context) {
    return  BlocBuilder<GraphCubit, GraphState>(
      builder: (context, state) {
        if (state is GraphLoading) {return _buildLoading();}
        else if (state is GraphError) {return const Text("something wrong");}
        else if (state is GraphLoaded) {
          final formattedYearlyData = state.graphModel.data ?? [];
          if (formattedYearlyData.isEmpty) {
            return const Center(
                child: Text(AppString.noDataFound,
                    style: TextStyle(
                        color: ColorHelper.primaryColor,
                        fontSize: FontHelper.size_16,
                        fontWeight: FontHelper.bold)));}
          double maxSteps = formattedYearlyData.map((day) => double.parse(day.steps?.toString() ?? '0')).reduce((a, b) => a > b ? a : b);
          // double stepInterval = (maxSteps / 5).ceilToDouble();
          double stepInterval = maxSteps > 0 ? (maxSteps / 5).ceilToDouble() : 1.0;
          String totalSteps = formattedYearlyData.map((value) => int.parse(value.steps?.toString() ?? '0')).reduce((a, b) => a + b).toStringAsFixed(2);

          // Get day labels
          List<String> days = formattedYearlyData.map((day) => getDayLabel(day.date?.toUpperCase() ?? '')).toList();


          // double maxSteps = context.read<GraphCubit>().formattedData.map((day) => double.parse(day.steps.toString())).reduce((a, b) => a > b ? a : b);
          // double stepInterval = (maxSteps / 5).ceilToDouble();
          // List<String> days = context.read<GraphCubit>().formattedData.map((day) => getDayLabel(day.date?.toUpperCase())).toList();

          return  formattedYearlyData.length == 0
              // ||  (maxSteps.toString() == '0.0' && stepInterval.toString() == '0.0')
              ? const Center(
            child:  Text(AppString.noDataFound,
                style: TextStyle(
                  color: ColorHelper.primaryColor,
                  fontSize: FontHelper.size_16,
                  fontWeight: FontHelper.bold,
                )),
          ): Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: simpleTextStack(
                      topText: AppString.thisYear,
                      bottomText: "$totalSteps Steps",
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      circleText(title: AppString.steps),
                      circleText(color: ColorHelper.secondaryColor, title: AppString.calorie),
                    ],
                  ),
                ],
              ),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(top: DimensHelper.dimens_40,left: DimensHelper.dimens_10,right: DimensHelper.dimens_10),
                  child: SizedBox(
                    width: days.length * 60.0, // Adjust width based on number of days
                    child: BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        maxY: maxSteps,
                        barGroups: List.generate(formattedYearlyData.length, (index) {
                          return BarChartGroupData(
                            x: index,
                            barRods: [
                              BarChartRodData(
                                toY: double.parse(formattedYearlyData[index].distanceKm.toString()??""),
                                color: ColorHelper.secondaryColor,
                                width: DimensHelper.dimens_12,
                              ),
                              BarChartRodData(
                                toY: double.parse(formattedYearlyData[index].steps.toString()??""),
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
                              reservedSize: 40,
                              interval: stepInterval,
                              getTitlesWidget: (value, meta) {
                                return Text(
                                  value.toInt().toString(),
                                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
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
                                  String dayLabel = days[index].substring(0, 5) + // First 3 letters
                                      days[index].substring(days[index].length - 1); // Week number
                                  return Text(
                                    dayLabel,
                                    style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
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
                ),
              ),
            ],
          );
        }
        return const SizedBox();
      },
    );
  }
}


Widget _buildLoading() => const Center(child: CircularProgressIndicator());
