import 'package:flutter/material.dart';

/// This icon button does not have any padding, margin around it
class TightIconButtonWidget extends StatelessWidget {
  final Widget icon;
  final void Function()? onTap;
  final EdgeInsetsGeometry padding;
  final BoxConstraints? constraints;
  const TightIconButtonWidget({
    super.key,
    required this.icon,
    this.onTap,
    this.padding = EdgeInsets.zero,
    this.constraints,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      padding: padding,
      constraints: constraints ?? const BoxConstraints(),
      visualDensity: const VisualDensity(
        horizontal: VisualDensity.minimumDensity,
        vertical: VisualDensity.minimumDensity,
      ),
      onPressed: onTap,
      icon: icon,
    );
  }
}

/// This text button does not have any padding, margin around it
class TightTextButtonWidget extends StatelessWidget {
  final void Function()? onTap;
  final Widget child;
  const TightTextButtonWidget({
    super.key,
    this.onTap,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero,
        minimumSize: const Size(12, 12),
        visualDensity: const VisualDensity(
          horizontal: VisualDensity.minimumDensity,
          vertical: VisualDensity.minimumDensity,
        ),
      ),
      child: child,
    );
  }
}

class ButtonWidget extends StatelessWidget {
  final void Function()? onTap;
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final ButtonStyle? style;
  const ButtonWidget({
    super.key,
    this.onTap,
    required this.child,
    this.padding,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onTap,
      style: FilledButton.styleFrom(
        elevation: onTap == null ? 0 : 5,
        padding: padding,
      ).merge(style),
      child: child,
    );
  }
}

class TextButtonWidget extends StatelessWidget {
  final void Function()? onTap;
  final String text;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? padding;
  const TextButtonWidget({
    super.key,
    this.onTap,
    required this.text,
    this.textStyle,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onTap,
      style: FilledButton.styleFrom(
        elevation: onTap == null ? 0 : 5,
        padding: padding,
      ),
      child: Text(text, style: textStyle, textAlign: TextAlign.center),
    );
  }
}

/* <-------- Raw button widget -------> */
class RawButtonWidget extends StatelessWidget {
  final Widget child;
  final void Function()? onTap;
  final double? borderRadiusValue;
  final Color? backgroundColor;
  final FocusNode? focusNode;
  final double elevation;
  final Color? shadowColor;
  final bool isCircleShape;
  final ShapeBorder? shape;

  const RawButtonWidget({
    super.key,
    required this.child,
    this.onTap,
    this.borderRadiusValue,
    this.backgroundColor,
    this.focusNode,
    this.elevation = 0,
    this.shadowColor,
    this.isCircleShape = false,
    this.shape,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor ?? Colors.transparent,
      elevation: elevation,
      shadowColor: shadowColor,
      shape: shape ?? (isCircleShape ? const CircleBorder() : null),
      borderRadius: isCircleShape
          ? null
          : borderRadiusValue != null
              ? BorderRadius.circular(borderRadiusValue!)
              : null,
      child: InkWell(
        onTap: onTap,
        customBorder: shape ?? (isCircleShape ? const CircleBorder() : null),
        borderRadius: isCircleShape
            ? null
            : borderRadiusValue != null
                ? BorderRadius.all(Radius.circular(borderRadiusValue!))
                : null,
        child: child,
      ),
    );
  }
}
