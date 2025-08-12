import 'package:flutter/material.dart';

class DotsIndicator extends StatelessWidget {
  const DotsIndicator({super.key, required this.currentIndex});
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        3,
        (index) => CustomDotIndicator(isSelected: index == currentIndex),
      ),
    );
  }
}

class CustomDotIndicator extends StatelessWidget {
  const CustomDotIndicator({super.key, this.isSelected = false});
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isSelected ? 32 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: Color(isSelected ? 0xFFF4EB7F2 : 0xFFE8E8E8),
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}
