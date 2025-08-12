import 'package:flutter/material.dart';
import 'package:responsive_dashboard/widgets/all_experience.dart';
import 'package:responsive_dashboard/widgets/quick_invoice.dart';

class AllExperienceAndOuickInvoice extends StatelessWidget {
  const AllExperienceAndOuickInvoice({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const AllExperience(),
        const SizedBox(height: 24),
        const QuickInvoice(),
        
      ],
    );
  }
}
