import 'package:flutter/material.dart';
import 'package:waka/ui/constants/ui_constants.dart';
import 'package:get/get.dart';

class VerticalGap extends StatelessWidget {
  const VerticalGap(this.height, {super.key});
  final double? height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: height);
  }
}

class HorizontalGap extends StatelessWidget {
  const HorizontalGap(this.width, {super.key});
  final double? width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: width);
  }
}

class ScreenTopGap extends StatelessWidget {
  const ScreenTopGap({
    super.key,
    this.height = AppUIConstants.screenTopGapSize,
  });
  final double height;

  @override
  Widget build(BuildContext context) {
    return VerticalGap(height);
  }
}

class ScreenBottomGap extends StatelessWidget {
  const ScreenBottomGap({
    super.key,
    this.height = AppUIConstants.screenBottomGapSize,
    this.includeViewPaddingBottom = true,
  });
  final double height;
  final bool includeViewPaddingBottom;

  @override
  Widget build(BuildContext context) {
    return VerticalGap(
      height +
          (includeViewPaddingBottom ? context.mediaQueryViewPadding.bottom : 0),
    );
  }
}

class SidePaddedWidget extends StatelessWidget {
  const SidePaddedWidget({
    required this.child,
    super.key,
    this.padding = AppUIConstants.screenSideGapSize,
  });
  final double padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: padding),
      child: child,
    );
  }
}

class ScaffoldBottomWidget extends StatelessWidget {
  const ScaffoldBottomWidget({
    required this.child,
    super.key,
    this.sidePadding = AppUIConstants.screenSideGapSize,
    this.topPadding = 5,
    this.bottomPadding = 10,
    this.backgroundColor,
  });
  final Color? backgroundColor;
  final double topPadding;
  final double bottomPadding;
  final double sidePadding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor,
      padding: EdgeInsets.fromLTRB(
        sidePadding,
        topPadding,
        sidePadding,
        bottomPadding + context.mediaQueryViewPadding.bottom,
      ),
      child: child,
    );
  }
}
