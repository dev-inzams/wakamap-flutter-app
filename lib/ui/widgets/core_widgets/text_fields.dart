import 'dart:async';

import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/widgets/core_widgets/autocomplete.dart';
import 'package:waka/ui/widgets/core_widgets/buttons.dart';
import 'package:waka/ui/widgets/core_widgets/loading.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';

/// Custom TextFormField configured with Theme.
class TextFormFieldWidget extends StatelessWidget {
  final String? initialText;
  final String? labelText;
  final Color? labelTextColor;
  final String? hintText;
  final Widget? errorWidget;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool isPasswordTextField;
  final bool isReadOnly;
  final BoxConstraints prefixIconConstraints;
  final TextInputType? textInputType;
  final BoxConstraints suffixIconConstraints;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? Function(String? text)? validator;
  final int? minLines;
  final int maxLines;
  final bool isRequired;
  final void Function()? onTap;
  final void Function(String)? onFieldSubmitted;
  final void Function(String text)? onChanged;
  final double prefixSpaceSize;
  final double suffixSpaceSize;
  const TextFormFieldWidget({
    super.key,
    this.initialText,
    this.labelText,
    this.labelTextColor,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.hintText,
    this.isPasswordTextField = false,
    this.prefixIconConstraints =
        const BoxConstraints(maxHeight: 48, maxWidth: 48),
    this.suffixIconConstraints =
        const BoxConstraints(maxHeight: 48, maxWidth: 48),
    this.isReadOnly = false,
    this.textInputType,
    this.controller,
    this.focusNode,
    this.isRequired = false,
    this.minLines,
    this.maxLines = 1,
    this.onTap,
    this.onFieldSubmitted,
    this.prefixSpaceSize = 24,
    this.suffixSpaceSize = 10,
    this.errorWidget,
    this.onChanged,
  });

  /// TextField widget
  Widget textFormFieldWidget() {
    return SizedBox(
      // height: (maxLines > 1 || (minLines ?? 1) > 1) ? null : 62,
      child: TextFormField(
        autovalidateMode: AutovalidateMode.onUserInteraction,
        initialValue: initialText,
        controller: controller,
        focusNode: focusNode,
        onTap: onTap,
        readOnly: isReadOnly,
        obscureText: isPasswordTextField,
        keyboardType: textInputType,
        validator: validator,
        minLines: minLines,
        maxLines: maxLines,
        decoration: InputDecoration(
          hintText: hintText,
          error: errorWidget,
          prefix: HorizontalGap(prefixSpaceSize),
          prefixIconConstraints: prefixIconConstraints,
          prefixIcon: prefixIcon != null
              ? Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: prefixIcon,
                )
              : null,
          contentPadding: const EdgeInsets.symmetric(vertical: 20),
          suffixIconConstraints: suffixIconConstraints,
          suffix: HorizontalGap(suffixSpaceSize),
          suffixIcon: suffixIcon != null
              ? Padding(
                  padding: const EdgeInsets.only(right: 15),
                  child: suffixIcon,
                )
              : null,
        ),
        onChanged: onChanged,
        onFieldSubmitted: onFieldSubmitted,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // If label text is not null, then show label as a separate Text widget
    // wrapped inside column widget.
    // Else, just return the TextFormField widget.
    if (labelText != null) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Label text
          Row(
            children: [
              Text(
                labelText!,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (isRequired)
                Text(
                  ' *',
                  style: TextStyle(fontWeight: FontWeight.w700)
                      .copyWith(color: AppColor.error),
                ),
            ],
          ),
          const VerticalGap(9),
          // Text field
          textFormFieldWidget(),
        ],
      );
    } else {
      // Text field
      return textFormFieldWidget();
    }
  }
}

class PhoneTextFormFieldWidget extends StatelessWidget {
  final String? initialText;
  final String? labelText;
  final Color? labelTextColor;
  final String? hintText;
  final Widget? errorWidget;
  final Widget? suffixIcon;
  final bool isPasswordTextField;
  final bool isReadOnly;
  final TextInputType? textInputType;
  final BoxConstraints suffixIconConstraints;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? Function(String? text)? validator;
  final int? minLines;
  final int maxLines;
  final bool isRequired;
  final void Function()? onTap;
  final void Function(String)? onFieldSubmitted;
  final void Function(String text)? onChanged;
  final double suffixSpaceSize;
  final CountryCode? initialCountryCode;
  final void Function(CountryCode)? onCountryCodeChanged;

  const PhoneTextFormFieldWidget({
    super.key,
    this.initialText,
    this.labelText,
    this.labelTextColor,
    this.suffixIcon,
    this.validator,
    this.hintText,
    this.isPasswordTextField = false,
    this.suffixIconConstraints =
        const BoxConstraints(maxHeight: 48, maxWidth: 48),
    this.isReadOnly = false,
    this.textInputType,
    this.controller,
    this.focusNode,
    this.isRequired = false,
    this.minLines,
    this.maxLines = 1,
    this.onTap,
    this.onFieldSubmitted,
    this.suffixSpaceSize = 10,
    this.errorWidget,
    this.onChanged,
    this.initialCountryCode,
    this.onCountryCodeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormFieldWidget(
      initialText: initialText,
      labelText: labelText,
      labelTextColor: labelTextColor,
      errorWidget: errorWidget,
      prefixSpaceSize: 5,
      prefixIconConstraints: BoxConstraints(maxWidth: 100),
      prefixIcon: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const VerticalGap(16),
          CountryCodePicker(
            initialSelection: initialCountryCode?.code,
            onChanged: onCountryCodeChanged,
            builder: (country) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 25,
                    child: Image.asset(
                      country?.flagUri ?? '',
                      package: 'country_code_picker',
                    ),
                  ),
                  const HorizontalGap(8),
                  Text(
                    country?.dialCode ?? '',
                  ),
                ],
              );
            },
          ),
        ],
      ),
      hintText: hintText,
      suffixIcon: suffixIcon,
      isPasswordTextField: isPasswordTextField,
      isReadOnly: isReadOnly,
      textInputType: textInputType,
      suffixIconConstraints: suffixIconConstraints,
      controller: controller,
      focusNode: focusNode,
      validator: validator,
      minLines: minLines,
      maxLines: maxLines,
      isRequired: isRequired,
      onTap: onTap,
      onFieldSubmitted: onFieldSubmitted,
      onChanged: onChanged,
      suffixSpaceSize: suffixSpaceSize,
    );
  }
}

class AppAutocompleteWidget<T extends Object> extends StatelessWidget {
  final FocusNode? focusNode;
  final TextEditingController? textEditingController;

  final Widget? prefixIcon;
  final String? hintText;
  final bool isLoading;
  final bool showCrossButton;
  final void Function()? onCrossTap;
  final void Function()? onTap;
  final void Function(T option) onOptionSelected;
  final String? errorText;
  final Widget Function(T option, bool isHighlighted) optionWidget;
  final String? initialText;
  final FutureOr<Iterable<T>> Function(String query) optionsBuilder;
  const AppAutocompleteWidget({
    super.key,
    this.isLoading = false,
    required this.onOptionSelected,
    this.errorText,
    required this.optionWidget,
    this.showCrossButton = true,
    this.hintText,
    this.initialText,
    required this.optionsBuilder,
    this.prefixIcon,
    this.focusNode,
    this.textEditingController,
    this.onTap,
    this.onCrossTap,
  });

  @override
  Widget build(BuildContext context) {
    return AutocompleteWidget<T>(
      initialValue:
          initialText == null ? null : TextEditingValue(text: initialText!),
      focusNode: focusNode,
      textEditingController: textEditingController,
      fieldViewBuilder:
          (context, textEditingController, focusNode, onFieldSubmitted) =>
              TextFormFieldWidget(
        controller: textEditingController,
        onTap: onTap,
        focusNode: focusNode,
        hintText: hintText,
        onFieldSubmitted: (value) => onFieldSubmitted(),
        prefixIcon: prefixIcon,
        suffixIcon: Stack(
          alignment: Alignment.center,
          children: [
            if (isLoading)
              const SizedBox.square(
                dimension: 32,
                child: CircularProgressIndicator(),
              ),
            if (showCrossButton)
              TightIconButtonWidget(
                icon: const Icon(Icons.close),
                onTap: onCrossTap ?? () => textEditingController.clear(),
              ),
          ],
        ),
      ),
      optionsBuilder: (textEditingValue) async {
        final query = textEditingValue.text.trim();
        if (query.isEmpty) {
          return [];
        }
        return await optionsBuilder(query);
      },
      optionWidget: optionWidget,
      onSelected: onOptionSelected,
    );
  }
}

class DropdownButtonFormFieldWidget<T> extends StatelessWidget {
  final T? value;
  final String hintText;
  final Widget? prefixIcon;
  final bool isLoading;
  final String? labelText;
  final List<T>? items;
  final String Function(T item)? getItemText;
  final BoxConstraints prefixIconConstraints;
  final Widget Function(T item)? getItemChild;
  final void Function(T? item)? onChanged;
  final String? Function(T? item)? validator;
  final TextEditingController? controller;
  final bool isDense;
  final bool isDisabled;
  final double? menuMaxHeight;
  final Widget? labelSuffixWidget;
  final String hint;
  final String labelSide;
  final Widget? prefix;
  final Widget? suffix;
  final bool required;
  final InputBorder boxBorder;
  final void Function()? onTap;
  final String? initialValue;
  final TextInputType? keyboardType;
  final bool? obscureText, readOnly;
  final int? maxLines;
  final int? lines;
  final int? maxLength;
  final TextInputType? type;
  final double? marginBottom;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final bool isRequired;
  final double? height;
  const DropdownButtonFormFieldWidget({
    super.key,
    this.value,
    required this.hintText,
    this.prefixIcon,
    this.items,
    this.getItemText,
    required this.onChanged,
    this.prefixIconConstraints =
        const BoxConstraints(maxHeight: 48, maxWidth: 48),
    this.labelText,
    this.validator,
    this.controller,
    this.isLoading = false,
    this.getItemChild,
    this.isDense = true,
    this.isDisabled = false,
    this.menuMaxHeight,
    this.labelSuffixWidget,
    this.hint = '',
    this.labelSide = '',
    this.prefix,
    this.suffix,
    this.required = false,
    this.boxBorder = InputBorder.none,
    this.onTap,
    this.initialValue,
    this.keyboardType,
    this.obscureText,
    this.readOnly,
    this.height,
    this.maxLines,
    this.lines,
    this.maxLength,
    this.type,
    this.marginBottom,
    this.textStyle,
    this.hintStyle,
    this.isRequired = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (labelText != null)
          Text(
            labelText!,
            style: TextStyle(fontSize: 16),
          ),
        if (labelText != null) const HorizontalGap(8),
        if (isLoading) const DropdownButtonFormFieldLoadingWidget(),
        IgnorePointer(
          ignoring: isDisabled,
          child: DropdownButtonFormField<T>(
            isExpanded: true,
            isDense: isDense,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: validator,
            initialValue: value,
            menuMaxHeight: menuMaxHeight,
            // borderRadius: const BorderRadius.all(Radius.circular(8)),

            hint: Text(
              hintText,
              // style: AppTextStyles.bodyLargeInterTextStyle.copyWith( color: AppUIConstants.hintTextColor,),
            ),
            disabledHint: Text(
              hintText,
              // style: AppTextStyles.bodyLargeInterTextStyle.copyWith( color: AppUIConstants.hintTextColor.withValues(alpha: 0.5),),
            ),
/*             icon: SizedBox.square(
              dimension: 18,
              child: SvgPictureAssetWidget(
                AppAssetImage.downArrowSVG,
                color: _isDisabled()
                    ? AppUIConstants.primaryColor.withValues(alpha: 0.5)
                    : AppUIConstants.primaryColor,
              ),
            ), */
            // iconEnabledColor: AppColors.bodyTextColor,
            // iconDisabledColor: AppColors.lineShapeColor,
/*                 decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: prefixIcon,
                  suffixIcon: suffix,
                  prefix: prefix,
                  prefixStyle: const TextStyle(
                    color: AppUIConstants.headingTextColor,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 18,
                  ),
                  border: boxBorder,
                  enabledBorder: boxBorder,
                  focusedBorder: boxBorder,
                  errorBorder: boxBorder,
                  errorMaxLines: 2,
                  focusedErrorBorder: boxBorder,
                  hintText: hint,
                  errorStyle: const TextStyle(
                    color: Colors.red,
                    fontSize: 14,
                  ),
                ), */
            items: items
                ?.map(
                  (e) => DropdownMenuItem(
                    value: e,
                    child: _getItemChildWidget(e),
                  ),
                )
                .toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _getItemChildWidget(T element) {
    if (getItemChild != null) {
      return getItemChild!(element);
    }
    if (getItemText != null) {
      return Text(getItemText!(element));
    }
    return const SizedBox.shrink();
  }
}
