import 'package:flutter/material.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/widgets/core_widgets/buttons.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';

class ProfileItemWidget extends StatelessWidget {
  final void Function()? onTap;
  final Widget icon;
  final String label;
  final String value;
  const ProfileItemWidget({
    super.key,
    this.onTap,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return RawButtonWidget(
      borderRadiusValue: 4,
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.only(top: 8),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColor.divider)),
        ),
        child: SidePaddedWidget(
          padding: 24,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox.square(
                dimension: 24,
                child: icon,
              ),
              const HorizontalGap(14),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                    const VerticalGap(12),
                    Text(value, style: TextStyle(color: Colors.black)),
                    const VerticalGap(14),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
