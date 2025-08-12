import 'package:flutter/material.dart';
import 'package:responsive_dashboard/models/experience_item_model.dart';
import 'package:responsive_dashboard/utils/app_styles.dart';
import 'package:responsive_dashboard/widgets/all_experience_item_header.dart';

class ActiveExperienceItem extends StatelessWidget {
  const ActiveExperienceItem({super.key, required this.item});
  final ExperienceItemModel item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 20,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF4EB7F2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(width: 1, color: Color(0xFF4EB7F2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AllExperienceItemHeader(
            icon: item.icon,
            backgroundColor: const Color(0x33FFFFFF),
            iconColor: Colors.white,
          ),
          SizedBox(height: 34),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              item.title,
              style: AppStyles.styleSemiBold16.copyWith(
                color: const Color(0xFFFAFAFA),
              ),
            ),
          ),
          SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              item.date,
              style: AppStyles.styleRegular14.copyWith(
                color: Color(0xFFFAFAFA),
              ),
            ),
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              item.amount,
              style: AppStyles.styleSemiBold24.copyWith(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
