import 'package:flutter/material.dart';
import 'package:responsive_dashboard/widgets/all_experience_and_ouick_invoice.dart';
import 'package:responsive_dashboard/widgets/income_section.dart';
import 'package:responsive_dashboard/widgets/my_card_and_transaction_section.dart';

class DashboardMobileLayout extends StatelessWidget {
  const DashboardMobileLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          AllExperienceAndOuickInvoice(),
          const SizedBox(height: 24),
          MyCardAndTransactionSection(),
          const SizedBox(height: 24),
          const IncomeSection(),
        ],
      ),
    );
  }
}
