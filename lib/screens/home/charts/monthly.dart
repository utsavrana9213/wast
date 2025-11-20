import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MonthlyBarChart extends StatelessWidget {
  String getDayLabel(String? timestamp) {
    DateTime dateTime = DateTime.parse(timestamp??"");
    return '${DateFormat('dd').format(dateTime)}-${DateFormat('EEE').format(dateTime).toUpperCase()}';
  }

  const MonthlyBarChart({super.key});

  @override
  Widget build(BuildContext context) {
    return  BlocBuilder<GraphCubit, GraphState>(
      builder: (context, state) {
        if (state is GraphLoading) {  return const Center(child: CircularProgressIndicator());}
        // if (state is GraphLoading) {return fixSizeLoader();}

        else if (state is GraphError) {return const Text("something wrong");}
        else if (state is GraphLoaded) {
          // double maxSteps = context.read<GraphCubit>().formattedData.map((day) => double.parse(day.steps.toString())).reduce((a, b) => a > b ? a : b);
          // double stepInterval = (maxSteps / 5).ceilToDouble();
          // List<String> days = context.read<GraphCubit>().formattedData.map((day) => getDayLabel(day.date?.toUpperCase())).toList();
          final formattedMonthlyData = state.graphModel.data ?? [];
          if (formattedMonthlyData.isEmpty) {
            return const Center(
                child: Text(AppString.noDataFound,
                    style: TextStyle(
                        color: ColorHelper.primaryColor,
                        fontSize: FontHelper.size_16,
                        fontWeight: FontHelper.bold)));}
          double maxSteps = formattedMonthlyData.map((day) => double.parse(day.steps?.toString() ?? '0')).reduce((a, b) => a > b ? a : b);
          // double stepInterval = (maxSteps / 5).ceilToDouble();
          double stepInterval = maxSteps > 0 ? (maxSteps / 5).ceilToDouble() : 1.0;
          String totalSteps = formattedMonthlyData.map((value) => int.parse(value.steps?.toString() ?? '0')).reduce((a, b) => a + b).toStringAsFixed(2);

          // Get day labels
          List<String> days = formattedMonthlyData.map((day) => getDayLabel(day.date?.toUpperCase() ?? '')).toList();


          return formattedMonthlyData.length == 0
              // ||  (maxSteps.toString() == '0.0' && stepInterval.toString() == '0.0')
                ? const Center(
              child:  Text(AppString.noDataFound,
                  style: TextStyle(
                    color: ColorHelper.primaryColor,
                    fontSize: FontHelper.size_16,
                    fontWeight: FontHelper.bold,
                  )),
            ):
            Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: simpleTextStack(
                      topText: AppString.thisMonth,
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
                        barGroups: List.generate(formattedMonthlyData.length, (index) {
                          return BarChartGroupData(
                            x: index,
                            barRods: [
                              BarChartRodData(
                                toY: double.parse(formattedMonthlyData[index].distanceKm.toString()??""),
                                color: ColorHelper.secondaryColor,
                                width: DimensHelper.dimens_12,
                              ),
                              BarChartRodData(
                                toY: double.parse(formattedMonthlyData[index].steps.toString()??""),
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




// class MonthlyBarChart extends StatelessWidget {
//   static const double _barWidth = DimensHelper.dimens_12;
//   static const double _barSpacing = 3.0;
//   static const double _barGroupWidth = 60.0;
//
//   const MonthlyBarChart({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<GraphCubit, GraphState>(
//       builder: (context, state) => _buildContent(context, state),
//     );
//   }
//
//   Widget _buildContent(BuildContext context, GraphState state) {
//     if (state is GraphLoading) {
//       return const Center(child: CircularProgressIndicator());
//     }

//     if (state is GraphError) {
//       return _buildError();
//     }
//     if (state is GraphLoaded) {
//       return _buildChart(state.graphModel.data ?? []);
//     }
//     return const SizedBox.shrink();
//   }
//
//   Widget _buildError() => const Center(
//     child: Text(
//       'Something went wrong',
//       style: TextStyle(
//         color: Colors.red,
//         fontSize: FontHelper.size_16,
//       ),
//     ),
//   );
//
//   Widget _buildChart(List<GraphData> data) {
//     final chartData = _prepareChartData(data);
//
//     if (data.isEmpty || chartData.maxSteps == 0) {
//       return _buildEmptyState();
//     }
//
//     return Column(
//       children: [
//         _buildHeader(chartData.totalSteps),
//         Expanded(
//           child: _buildChartView(data, chartData),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildEmptyState() => const Center(
//     child: Text(
//       AppString.noDataFound,
//       style: TextStyle(
//         color: ColorHelper.primaryColor,
//         fontSize: FontHelper.size_16,
//         fontWeight: FontHelper.bold,
//       ),
//     ),
//   );
//
//   Widget _buildHeader(String totalSteps) => Padding(
//     padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_10),
//     child: Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Flexible(
//           child: _TextStack(
//             title: AppString.thisMonth,
//             subtitle: '$totalSteps Steps',
//           ),
//         ),
//         const _Legend(),
//       ],
//     ),
//   );
//
//   Widget _buildChartView(List<GraphData> data, _ChartData chartData) => SingleChildScrollView(
//     scrollDirection: Axis.horizontal,
//     padding: const EdgeInsets.only(
//       top: DimensHelper.dimens_40,
//       left: DimensHelper.dimens_10,
//       right: DimensHelper.dimens_10,
//     ),
//     child: SizedBox(
//       width: chartData.days.length * _barGroupWidth,
//       child: BarChart(
//         BarChartData(
//           alignment: BarChartAlignment.spaceAround,
//           maxY: chartData.maxSteps,
//           barGroups: _createBarGroups(data),
//           titlesData: _createTitlesData(chartData),
//           borderData: FlBorderData(show: false),
//           gridData: const FlGridData(show: true),
//           barTouchData: _createTouchData(),
//         ),
//       ),
//     ),
//   );
//
//   _ChartData _prepareChartData(List<GraphData> data) {
//     final steps = data.map((d) => _parseDouble(d.steps)).toList();
//     final maxSteps = steps.isEmpty ? 0 : steps.reduce((a, b) => a > b ? a : b);
//     final stepInterval = maxSteps > 0 ? (maxSteps / 5).ceilToDouble() : 1.0;
//     final totalSteps = steps.isEmpty ? '0.00' : steps.reduce((a, b) => a + b).toStringAsFixed(2);
//     final days = data.map((d) => _formatDayLabel(d.date)).toList();
//     return _ChartData(maxSteps, stepInterval, totalSteps, days);
//   }
//
//   List<BarChartGroupData> _createBarGroups(List<GraphData> data) =>
//       List.generate(data.length, (index) => BarChartGroupData(
//         x: index,
//         barRods: [
//           BarChartRodData(
//             toY: _parseDouble(data[index].distanceKm),
//             color: ColorHelper.secondaryColor,
//             width: _barWidth,
//           ),
//           BarChartRodData(
//             toY: _parseDouble(data[index].steps),
//             color: ColorHelper.primaryColor,
//             width: _barWidth,
//           ),
//         ],
//         barsSpace: _barSpacing,
//       ));
//
//   FlTitlesData _createTitlesData(_ChartData chartData) => FlTitlesData(
//     leftTitles: AxisTitles(
//       sideTitles: SideTitles(
//         showTitles: true,
//         reservedSize: 40,
//         interval: chartData.stepInterval,
//         getTitlesWidget: (value, meta) => Text(
//           value.toInt().toString(),
//           style: const TextStyle(
//             fontSize: 12,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//     ),
//     bottomTitles: AxisTitles(
//       sideTitles: SideTitles(
//         showTitles: true,
//         getTitlesWidget: (value, meta) {
//           final index = value.toInt();
//           if (index >= 0 && index < chartData.days.length) {
//             final label = chartData.days[index];
//             final formattedLabel = '${label.substring(0, 2)}${label.substring(label.length - 1)}';
//             return Text(
//               formattedLabel,
//               style: const TextStyle(
//                 fontSize: 10,
//                 fontWeight: FontWeight.bold,
//               ),
//             );
//           }
//           return const SizedBox.shrink();
//         },
//       ),
//     ),
//     topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
//     rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
//   );
//
//   BarTouchData _createTouchData() => BarTouchData(
//     touchTooltipData: BarTouchTooltipData(
//       getTooltipColor: (_) => Colors.white,
//       tooltipBorder: const BorderSide(color: ColorHelper.grey300),
//       tooltipRoundedRadius: 8,
//       tooltipPadding: const EdgeInsets.all(DimensHelper.dimens_4),
//     ),
//   );
//
//   String _formatDayLabel(String? timestamp) {
//     if (timestamp == null || timestamp.isEmpty) return '';
//     final dateTime = DateTime.parse(timestamp);
//     return '${DateFormat('dd').format(dateTime)}-${DateFormat('EEE').format(dateTime).toUpperCase()}';
//   }
//
//   double _parseDouble(dynamic value) => double.tryParse(value?.toString() ?? '0') ?? 0;
// }
//
// class _ChartData {
//   final dynamic maxSteps;
//   final dynamic stepInterval;
//   final String totalSteps;
//   final List<String> days;
//
//   _ChartData(this.maxSteps, this.stepInterval, this.totalSteps, this.days);
// }
//
// class _TextStack extends StatelessWidget {
//   final String title;
//   final String subtitle;
//
//   const _TextStack({required this.title, required this.subtitle});
//
//   @override
//   Widget build(BuildContext context) => Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text(
//         title,
//         style: const TextStyle(
//           fontSize: FontHelper.size_16,
//           fontWeight: FontHelper.bold,
//         ),
//       ),
//       Text(
//         subtitle,
//         style: const TextStyle(
//           fontSize: FontHelper.size_14,
//         ),
//       ),
//     ],
//   );
// }
//
// class _Legend extends StatelessWidget {
//   const _Legend();
//
//   @override
//   Widget build(BuildContext context) => const Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       _LegendItem(
//         title: AppString.steps,
//         color: ColorHelper.primaryColor,
//       ),
//       SizedBox(height: 4),
//       _LegendItem(
//         title: AppString.calorie,
//         color: ColorHelper.secondaryColor,
//       ),
//     ],
//   );
// }
//
// class _LegendItem extends StatelessWidget {
//   final String title;
//   final Color color;
//
//   const _LegendItem({required this.title, required this.color});
//
//   @override
//   Widget build(BuildContext context) => Row(
//     mainAxisSize: MainAxisSize.min,
//     children: [
//       Container(
//         width: 10,
//         height: 10,
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           color: color,
//         ),
//       ),
//       const SizedBox(width: 6),
//       Text(
//         title,
//         style: const TextStyle(fontSize: FontHelper.size_12),
//       ),
//     ],
//   );
// }