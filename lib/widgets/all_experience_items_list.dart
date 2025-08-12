import 'package:flutter/material.dart';
import 'package:responsive_dashboard/models/experience_item_model.dart';
import 'package:responsive_dashboard/utils/app_assets.dart';
import 'package:responsive_dashboard/widgets/all_experience_item.dart';

class AllExperienceItemsList extends StatefulWidget {
  const AllExperienceItemsList({super.key});

  @override
  State<AllExperienceItemsList> createState() => _AllExperienceItemsListState();
}

class _AllExperienceItemsListState extends State<AllExperienceItemsList> {
  final List<ExperienceItemModel> experienceItems = [
    ExperienceItemModel(
      icon: Assets.imagesMoneys,
      title: 'Balance',
      date: 'April 2022',
      amount: r'$20,129',
    ),
    ExperienceItemModel(
      icon: Assets.imagesIncome,
      title: 'Income',
      date: 'April 2022',
      amount: r'$20,129',
    ),
    ExperienceItemModel(
      icon: Assets.imagesExpenses,
      title: 'Expenses',
      date: 'April 2022',
      amount: r'$20,129',
    ),
  ];
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = 0;
              });
            },
            child: AllExperienceItem(
              experienceItem: experienceItems[0],
              isSelected: 0 == selectedIndex,
            ),
          ),
        ),
        const SizedBox(width: 8,),
        Expanded(
          flex: 1,
          child: GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = 1;
              });
            },
            child: AllExperienceItem(
              experienceItem: experienceItems[1],
              isSelected: 1 == selectedIndex,
            ),
          ),
        ),
        const SizedBox(width: 8,),
        Expanded(
          flex: 1,
          child: GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = 2;
              });
            },
            child: AllExperienceItem(
              experienceItem: experienceItems[2],
              isSelected: 2 == selectedIndex,
            ),
          ),
        ),
      ],
    );
  }
}
