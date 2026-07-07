import 'package:flutter/material.dart';
import 'package:waka/services/mobile_performance_service.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/widgets/core_widgets/buttons.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';

class NearestSuggestionTabWidget extends StatelessWidget {
  final void Function()? onTap;
  final bool isSelected;
  final String label;
  final String imageUrl;
  const NearestSuggestionTabWidget({
    super.key,
    this.onTap,
    required this.isSelected,
    required this.label,
    this.imageUrl = '',
  });

  @override
  Widget build(BuildContext context) {
    return RawButtonWidget(
      onTap: onTap,
      shape: StadiumBorder(),
      backgroundColor: isSelected
          ? AppColor.primary
          : AppColor.primary.withValues(alpha: 0.1),
      child: Container(
        alignment: Alignment.center,
        decoration: ShapeDecoration(
          shape: StadiumBorder(side: BorderSide(color: AppColor.primary)),
        ),
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (imageUrl.isNotEmpty)
              SizedBox.square(
                dimension: 25,
                child: CircleAvatar(
                  backgroundColor: isSelected
                      ? AppColor.primary
                      : AppColor.primary.withValues(alpha: 0.1),
                  foregroundImage: WakaImageCacheManager.provider(
                    imageUrl,
                    maxHeight: 100,
                    maxWidth: 100,
                  ),
                ),
              ),
            const HorizontalGap(5),
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.white : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
