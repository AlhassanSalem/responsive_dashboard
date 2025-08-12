import 'package:flutter/material.dart';
import 'package:responsive_dashboard/widgets/title_and_text_field.dart';

class QuickInvoiceForm extends StatelessWidget {
  const QuickInvoiceForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TitleAndTextField(
                title: 'Customer name',
                hint: 'Type customer name',
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              child: TitleAndTextField(
                title: 'Customer Email',
                hint: 'Type customer email',
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: TitleAndTextField(
                title: 'Item name',
                hint: 'Type item name',
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              child: TitleAndTextField(title: 'Item mount', hint: 'USD'),
            ),
          ],
        ),
      ],
    );
  }
}
