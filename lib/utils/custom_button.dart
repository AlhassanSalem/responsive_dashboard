import 'package:flutter/material.dart';
import 'package:responsive_dashboard/utils/app_styles.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.textColor,
    this.backgroundColor,
    required this.title,
  });
  final Color? textColor, backgroundColor;
  final String title;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},

      style: ElevatedButton.styleFrom(
        elevation: 0,
        minimumSize: Size(double.infinity, 62),
        backgroundColor: backgroundColor ?? Colors.white,

        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
      ),
      child: Text(
        title,
        style: AppStyles.styleSemiBold18.copyWith(color: textColor),
      ),
    );
  }
}
