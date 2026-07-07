import 'package:flutter/material.dart';
import 'package:waka/ui/constants/asset_images.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';

class BottomCompassWidget extends StatelessWidget {
  const BottomCompassWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ScaffoldBottomWidget(
      backgroundColor: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox.square(
            dimension: 53,
            child: Image.asset(AppAssetImage.compassImage),
          ),
        ],
      ),
    );
  }
}
