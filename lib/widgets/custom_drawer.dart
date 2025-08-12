import 'package:flutter/material.dart';
import 'package:responsive_dashboard/models/drawer_item_model.dart';
import 'package:responsive_dashboard/models/user_model.dart';
import 'package:responsive_dashboard/utils/app_assets.dart';
import 'package:responsive_dashboard/widgets/drawer_items_list.dart';
import 'package:responsive_dashboard/widgets/in_active_drawer_item.dart';
import 'package:responsive_dashboard/widgets/user_info_card.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.8,
      color: Colors.white,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: UserInfoCard(
              userModel: UserModel(
                image: Assets.imagesAvater1, 
                name: 'Lekan Okeowo',
                email: 'demo@gmail.com',
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 20)),
          const DrawerItemsList(),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              children: [
                const Expanded(child: SizedBox(height: 20)),
                InActiveDrawerItem(
                  item: DrawerItemModel(
                    title: 'Settings',
                    icon: Assets.imagesSetting,
                  ),
                ),
                InActiveDrawerItem(
                  item: DrawerItemModel(
                    title: 'Logout',
                    icon: Assets.imagesLogout,
                  ),
                ),
                const SizedBox(height: 48),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
