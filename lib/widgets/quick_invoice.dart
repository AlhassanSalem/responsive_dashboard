import 'package:flutter/material.dart';
import 'package:responsive_dashboard/utils/custom_button.dart';
import 'package:responsive_dashboard/widgets/custom_background_container.dart';
import 'package:responsive_dashboard/widgets/latest_transaction.dart';
import 'package:responsive_dashboard/widgets/quick_invoice_form.dart';
import 'package:responsive_dashboard/widgets/quick_invoice_header.dart';

class QuickInvoice extends StatelessWidget {
  const QuickInvoice({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomBackgroundContainer(
      padding: 24,
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          QuickInvoiceHeader(),
          SizedBox(height: 24),
          LatestTransaction(),
          Divider(color: Color(0XFFF1F1F1), height: 48),
          QuickInvoiceForm(),
          SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  title: 'Add more details',
                  textColor: Color(0xFF4EB7F2),
                ),
              ),
              SizedBox(width: 24),
              Expanded(
                child: CustomButton(
                  title: 'Send Money',
                  backgroundColor: Color(0xFF4EB7F2),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
