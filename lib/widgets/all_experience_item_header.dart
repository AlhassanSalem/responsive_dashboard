import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:responsive_dashboard/utils/app_assets.dart';

class AllExperienceItemHeader extends StatelessWidget {
  const AllExperienceItemHeader({
    super.key,
    required this.icon,
    this.iconColor,
    this.backgroundColor,
  });
  final String icon;
  final Color? iconColor, backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 60),
            child: AspectRatio(
              aspectRatio: 1,
              child: Container(
                decoration: ShapeDecoration(
                  color: backgroundColor ?? const Color(0xFFFAFAFA),
                  shape: OvalBorder(),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    icon,
                    colorFilter: ColorFilter.mode(
                      iconColor ?? const Color(0xFF4EB7F2),
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        SvgPicture.asset(
          Assets.imagesArrowRight,
          fit: BoxFit.scaleDown,
          colorFilter: ColorFilter.mode(
            backgroundColor == null ? const Color(0xFF064061) : Colors.white,
            BlendMode.srcIn,
          ),
        ),
      ],
    );
  }
}
