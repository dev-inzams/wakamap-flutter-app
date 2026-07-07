import 'package:flutter/material.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/widgets/core_widgets/buttons.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';

class DrawerButtonWidget extends StatelessWidget {
  final void Function()? onTap;
  final Widget icon;
  final String label;
  const DrawerButtonWidget({
    super.key,
    this.onTap,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return RawButtonWidget(
      borderRadiusValue: 4,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            SizedBox.square(dimension: 24, child: icon),
            const HorizontalGap(10),
            Text(
              label,
              style: const TextStyle(
                color: AppColor.primary,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BottomNavButtonWidget extends StatelessWidget {
  final void Function()? onTap;
  final bool isSelected;
  final bool showOnlyIcon;
  final Widget icon;
  final Widget selectedIcon;
  final String label;
  const BottomNavButtonWidget({
    super.key,
    this.onTap,
    this.showOnlyIcon = false,
    required this.icon,
    this.label = '',
    required this.isSelected,
    required this.selectedIcon,
  });

  @override
  Widget build(BuildContext context) {
    final shouldShowLabel = !showOnlyIcon && isSelected && label.isNotEmpty;
    final navButtonHeight =
        showOnlyIcon ? 66.0 : (shouldShowLabel ? 70.0 : 60.0);
    return RawButtonWidget(
      borderRadiusValue: 8,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        height: navButtonHeight,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            isSelected ? selectedIcon : icon,
            if (shouldShowLabel) ...[
              const VerticalGap(5),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColor.selectedState,
                  fontSize: 12,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
