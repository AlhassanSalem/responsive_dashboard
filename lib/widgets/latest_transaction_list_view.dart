import 'package:flutter/material.dart';
import 'package:responsive_dashboard/models/user_model.dart';
import 'package:responsive_dashboard/utils/app_assets.dart';
import 'package:responsive_dashboard/widgets/user_info_card.dart';

class LatestTransactionListView extends StatelessWidget {
  const LatestTransactionListView({super.key});

  static const List<UserModel> transactionItems = [
    UserModel(
      image: Assets.imagesAvater1,
      name: 'Madrani Andi',
      email: 'Madraniadi20@gmail.com',
    ),
    UserModel(
      image: Assets.imagesAvater2,
      name: 'Josua Nunito',
      email: 'Josh Nunito@gmail.com',
    ),
    UserModel(
      image: Assets.imagesAvater3,
      name: 'Madrani Andi',
      email: 'Madraniadi20@gmail.com',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(
          transactionItems.length,
          (index) => IntrinsicWidth(
            child: UserInfoCard(userModel: transactionItems[index]),
          ),
        ),
      ),
    );
  }
}
