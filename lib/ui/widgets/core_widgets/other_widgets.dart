// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:waka/services/mobile_performance_service.dart';
import 'package:flutter_svg/svg.dart';
import 'package:waka/ui/constants/asset_images.dart';

import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/constants/ui_constants.dart';
import 'package:waka/ui/widgets/core_widgets/loading.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';

class DividerWidget extends StatelessWidget {
  final double height;
  final Color color;
  const DividerWidget({
    super.key,
    this.height = 1,
    this.color = AppColor.primary,
  });

  @override
  Widget build(BuildContext context) {
    return Divider(height: height, thickness: height, color: color);
  }
}

class CheckboxWidget extends StatelessWidget {
  final bool? value;
  final void Function(bool?)? onChanged;
  const CheckboxWidget({
    super.key,
    this.value,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Checkbox(
      value: value,
      visualDensity: const VisualDensity(
        vertical: VisualDensity.minimumDensity,
        horizontal: VisualDensity.minimumDensity,
      ),
      onChanged: onChanged,
    );
  }
}

class SvgPictureAssetWidget extends StatelessWidget {
  final String assetName;
  final double? height;
  final double? width;
  final Color? color;
  final String? package;
  final BoxFit fit;
  const SvgPictureAssetWidget(
    this.assetName, {
    super.key,
    this.height,
    this.width,
    this.color,
    this.package,
    this.fit = BoxFit.contain,
  });

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      assetName,
      height: height,
      width: width,
      fit: fit,
      colorFilter:
          color == null ? null : ColorFilter.mode(color!, BlendMode.srcIn),
    );
  }
}

class CardWidget extends StatelessWidget {
  final EdgeInsetsGeometry padding;
  final Widget child;
  final Color? backgroundColor;
  const CardWidget({
    super.key,
    this.padding = const EdgeInsets.symmetric(horizontal: 14),
    required this.child,
    this.backgroundColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            offset: Offset(1, 1),
            color: Colors.black.withValues(alpha: 0.25),
          ),
        ],
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }
}

class ErrorLoadedIconWidget extends StatelessWidget {
  final bool isLargeIcon;
  const ErrorLoadedIconWidget({
    super.key,
    this.isLargeIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Icon(
        Icons.error_outline,
        size: isLargeIcon ? 40 : null,
        color: AppColor.error,
      ),
    );
  }
}

class CachedNetworkImageWidget extends StatelessWidget {
  final String imageURL;
  final BoxFit boxFit;
  final int? cacheHeight;
  final int? cacheWidth;
  final Widget Function(
    BuildContext context,
    ImageProvider<Object> imageProvider,
  )? imageBuilder;
  const CachedNetworkImageWidget({
    super.key,
    required this.imageURL,
    this.boxFit = BoxFit.cover,
    this.cacheHeight,
    this.cacheWidth,
    this.imageBuilder,
  });

  @override
  Widget build(BuildContext context) {
    final placeholderProvider = Image.asset(
      AppAssetImage.imagePlaceholderIconImage,
      fit: BoxFit.contain,
    ).image;
    Widget buildPlaceholder() => imageBuilder == null
        ? Image.asset(
            AppAssetImage.imagePlaceholderIconImage,
            fit: BoxFit.contain,
          )
        : imageBuilder!.call(context, placeholderProvider);

    return imageURL.isEmpty
        ? buildPlaceholder()
        : CachedNetworkImage(
            imageUrl: imageURL,
            cacheManager: WakaImageCacheManager.instance,
            placeholder: (context, url) =>
                const LoadingImagePlaceholderWidget(),
            errorWidget: (context, url, error) => buildPlaceholder(),
            imageBuilder: imageBuilder,
            memCacheHeight: cacheHeight,
            memCacheWidth: cacheWidth,
            maxHeightDiskCache: cacheHeight,
            maxWidthDiskCache: cacheWidth,
            fit: boxFit,
          );
  }
}

class ErrorPaginationWidget extends StatelessWidget {
  final String errorMessage;
  const ErrorPaginationWidget({
    super.key,
    this.errorMessage = AppUIConstants.somethingWentWrongMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      width: 150,
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const ErrorLoadedIconWidget(isLargeIcon: true),
          const VerticalGap(5),
          Text(
            errorMessage,
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
