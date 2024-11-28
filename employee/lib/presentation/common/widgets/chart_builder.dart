import 'package:awesome_circular_chart/awesome_circular_chart.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';

import '../../resources/color_manager.dart';

class AppPieChart extends StatelessWidget {
  const AppPieChart(
      {super.key,
      required this.percent,
      required this.color,
      required this.label});
  final int percent;
  final Color color;
  final String label;

  int get inactivePercent => percent >= 100 ? 0 : 100 - percent;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedCircularChart(
          size: const Size.fromRadius(AppSize.s80),
          initialChartData: <CircularStackEntry>[
            CircularStackEntry(
              <CircularSegmentEntry>[
                CircularSegmentEntry(
                  percent.toDouble(),
                  color,
                  rankKey: 'completed',
                ),
                CircularSegmentEntry(
                  inactivePercent.toDouble(),
                  ColorManager.grey1,
                  rankKey: 'remaining',
                ),
              ],
              rankKey: 'progress',
            ),
          ],
          chartType: CircularChartType.Radial,
          percentageValues: true,
          edgeStyle: SegmentEdgeStyle.round,
          holeLabel: '$percent%',
          labelStyle: context.textTheme.headlineMedium,
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSize.s10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  stops: const [0.5, 1],
                  colors: [
                    color,
                    ColorManager.grey1,
                  ],
                ),
                borderRadius: BorderRadius.circular(AppSize.s5),
              ),
            ),
            AppSize.s5.width,
            Text(label),
          ],
        ),
      ],
    );
  }
}
