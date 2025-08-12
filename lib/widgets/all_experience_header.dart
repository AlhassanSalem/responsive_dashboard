import 'package:flutter/material.dart';
import 'package:responsive_dashboard/utils/app_styles.dart';
import 'package:responsive_dashboard/widgets/range_options.dart';

class AllExperienceHeader extends StatelessWidget {
  const AllExperienceHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('All Experiences', style: AppStyles.styleSemiBold16),
        RangeOptions(),
      ],
    );
  }
}
