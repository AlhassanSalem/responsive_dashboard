import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:responsive_dashboard/utils/app_styles.dart';

class IncomeChart extends StatefulWidget {
  const IncomeChart({super.key});

  @override
  State<IncomeChart> createState() => _IncomeChartState();
}

class _IncomeChartState extends State<IncomeChart> {
  int activeIndex = -1;
  @override
  Widget build(BuildContext context) {
    return AspectRatio(aspectRatio: 1, child: PieChart(getChartData()));
  }

  PieChartData getChartData() {
    return PieChartData(
      pieTouchData: PieTouchData(
        enabled: true,
        touchCallback: (event, response) {
          activeIndex = response?.touchedSection?.touchedSectionIndex ?? -1;
          setState(() {});
        },
      ),
      sectionsSpace: 0,

      sections: [
        PieChartSectionData(
          titleStyle: AppStyles.styleBold16.copyWith(color: Colors.white),
          color: Color(0xFF208CC8),
          value: 40,
          title: 'Design service',
          radius: activeIndex == 0 ? 60 : 50,
          showTitle: activeIndex == 0,
        ),
        PieChartSectionData(
          titleStyle: AppStyles.styleBold16.copyWith(color: Colors.white),
          color: Color(0xFF4EB7F2),
          value: 25,
          radius: activeIndex == 1 ? 60 : 50,
          showTitle: activeIndex == 1,
        ),
        PieChartSectionData(
          titleStyle: AppStyles.styleBold16.copyWith(color: Colors.white),
          color: Color(0xFF064061),
          value: 20,
          radius: activeIndex == 2 ? 60 : 50,
          showTitle: activeIndex == 2,
        ),
        PieChartSectionData(
          titleStyle: AppStyles.styleBold16.copyWith(color: Colors.white),
          color: Color(0xFFE2DECD),
          value: 22,
          radius: activeIndex == 3 ? 60 : 50,
          showTitle: activeIndex == 3,
        ),
      ],
    );
  }
}
