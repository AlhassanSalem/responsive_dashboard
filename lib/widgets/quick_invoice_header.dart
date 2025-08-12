import 'package:flutter/material.dart';
import 'package:responsive_dashboard/utils/app_styles.dart';

class QuickInvoiceHeader extends StatelessWidget {
  const QuickInvoiceHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Quick Invoice', style: AppStyles.styleSemiBold20),
        CircleAvatar(
          radius: 24,
          backgroundColor: const Color(0xFFFAFAFA),
          child: Icon(Icons.add, color: const Color(0xFF4EB7F2)),
        ),
      ],
    );
  }
}
