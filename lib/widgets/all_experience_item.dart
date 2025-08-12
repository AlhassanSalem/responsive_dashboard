import 'package:flutter/material.dart';
import 'package:responsive_dashboard/models/experience_item_model.dart';
import 'package:responsive_dashboard/widgets/active_experience_item.dart';
import 'package:responsive_dashboard/widgets/in_active_experience_item.dart';

class AllExperienceItem extends StatelessWidget {
  const AllExperienceItem({
    super.key,
    required this.experienceItem,
    this.isSelected = false,
  });
  final ExperienceItemModel experienceItem;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return isSelected
        ? ActiveExperienceItem(item: experienceItem,)
        : InactiveExperienceItem(item: experienceItem, isActive: isSelected);
  }
}
