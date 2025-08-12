import 'package:flutter/material.dart';
import 'package:responsive_dashboard/models/experience_item_model.dart';
import 'package:responsive_dashboard/utils/app_styles.dart';
import 'package:responsive_dashboard/widgets/all_experience_item_header.dart';

class InactiveExperienceItem extends StatelessWidget {
  const InactiveExperienceItem({
    super.key,
    required this.item,
    this.isActive = false,
  });
  final ExperienceItemModel item;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 20,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF1F1F1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AllExperienceItemHeader(icon: item.icon),
          SizedBox(height: 34),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(item.title, style: AppStyles.styleSemiBold16),
          ),
          SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              item.date,
              style: AppStyles.styleRegular14.copyWith(
                color: const Color(0xFFAAAAAA),
              ),
            ),
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(item.amount, style: AppStyles.styleSemiBold24),
          ),
        ],
      ),
    );
  }
}
