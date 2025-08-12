import 'package:flutter/material.dart';
import 'package:responsive_dashboard/models/income_detailes_model.dart';
import 'package:responsive_dashboard/widgets/income_item.dart';

class IncomeDetails extends StatelessWidget {
  const IncomeDetails({super.key});

  static const items = [
    IncomeDetailesModel(
      color: Color(0xFF208CC8),
      title: 'Design service',
      value: '40%',
    ),
    IncomeDetailesModel(
      color: Color(0xFF4EB7F2),
      title: 'Design product',
      value: '25%',
    ),
    IncomeDetailesModel(
      color: Color(0xFF064061),
      title: 'Product royalti',
      value: '20%',
    ),
    IncomeDetailesModel(color: Color(0xFFE2DECD), title: 'Other', value: '22%'),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(items.length, (index) {
        return IncomeItem(itemModel: items[index]);
      }),
    );
  }
}
