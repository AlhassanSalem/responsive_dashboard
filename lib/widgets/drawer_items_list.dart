import 'package:flutter/material.dart';
import 'package:responsive_dashboard/models/drawer_item_model.dart';
import 'package:responsive_dashboard/utils/app_assets.dart';
import 'package:responsive_dashboard/widgets/dawer_item.dart';

class DrawerItemsList extends StatefulWidget {
  const DrawerItemsList({super.key});

  @override
  State<DrawerItemsList> createState() => _DrawerItemsListState();
}

class _DrawerItemsListState extends State<DrawerItemsList> {
  final List<DrawerItemModel> drawerItems = [
    DrawerItemModel(title: 'Dashboard', icon: Assets.imagesCategory),
    DrawerItemModel(title: 'My Transaction', icon: Assets.imagesTransaction),
    DrawerItemModel(title: 'Statistics', icon: Assets.imagesStatistics),
    DrawerItemModel(title: 'Wallet Account', icon: Assets.imagesWallet),
    DrawerItemModel(title: 'My Investments', icon: Assets.imagesInvestments),
  ];
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            setState(() {
              selectedIndex = index;
            });
          },
          child: Padding(
            padding: const EdgeInsetsDirectional.only(end: 20, top: 20),
            child: DrawerItem(
              item: drawerItems[index],
              isActive: selectedIndex == index,
            ),
          ),
        );
      },
      itemCount: drawerItems.length,
    );
  }
}
