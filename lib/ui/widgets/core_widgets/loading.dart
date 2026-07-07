import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:waka/ui/constants/asset_images.dart';
import 'package:waka/ui/constants/colors.dart';

class LoadingPlaceholderWidget extends StatelessWidget {
  final Widget child;
  final Color baseColor;
  final Color highlightColor;
  const LoadingPlaceholderWidget({
    super.key,
    required this.child,
    this.baseColor = AppColor.bodyTextColor,
    this.highlightColor = AppColor.bodyTextColor2,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: child,
    );
  }
}

class LoadingImagePlaceholderWidget extends StatelessWidget {
  const LoadingImagePlaceholderWidget({
    super.key,
    this.height,
    this.width,
    this.loadingAssetImageLocation = AppAssetImage.imagePlaceholderIconImage,
    this.baseColor = AppColor.bodyTextColor,
    this.highlightColor = AppColor.bodyTextColor2,
  });
  final double? height;
  final double? width;
  final String loadingAssetImageLocation;
  final Color baseColor;
  final Color highlightColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: LoadingPlaceholderWidget(
        baseColor: baseColor,
        highlightColor: highlightColor,
        child: Image.asset(loadingAssetImageLocation),
      ),
    );
  }
}

class LoadingTextWidget extends StatelessWidget {
  final double height;
  const LoadingTextWidget({
    super.key,
    this.height = 15,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
      ),
    );
  }
}

class DropdownButtonFormFieldLoadingWidget extends StatelessWidget {
  const DropdownButtonFormFieldLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return LoadingPlaceholderWidget(
      child: Container(
        height: 60,
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(4)),
          border: Border.all(width: 2),
        ),
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(width: 125, child: LoadingTextWidget()),
              Spacer(),
              Icon(
                Icons.keyboard_arrow_down,
                color: AppColor.label,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
