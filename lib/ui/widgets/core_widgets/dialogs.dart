import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/constants/ui_constants.dart';
import 'package:waka/ui/widgets/core_widgets/buttons.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';
import 'package:waka/utils/helpers/helper.dart';

class AppDialog {
  static Future<Object?> showErrorDialog({
    String titleText = 'Sorry',
    required String messageText,
    String okButtonText = 'Okay',
    void Function()? onOkButtonTap,
    bool isDismissable = true,
  }) async {
    return await AppHelper.showDialog(
      child: PopScope(
        canPop: isDismissable,
        child: AlertDialogWidget(
          backgroundColor: Colors.white,
          titleWidget: Column(
            children: [
              Icon(
                Icons.error,
                size: 40,
                color: AppColor.error,
              ),
              const VerticalGap(16),
              Text(
                titleText,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600)
                    .copyWith(color: Colors.red),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          contentWidget: Text(
            messageText,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          actionWidgets: [
            ButtonWidget(
              onTap: onOkButtonTap ??
                  () {
                    Get.back(result: true);
                  },
              style: FilledButton.styleFrom(
                backgroundColor: AppColor.error,
                textStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  fontFamily: AppUIConstants.fontFamilyMulish,
                ),
              ),
              child: Text(okButtonText),
            ),
          ],
        ),
      ),
    );
  }
}

class AlertDialogWidget extends StatelessWidget {
  final List<Widget>? actionWidgets;
  final Widget? contentWidget;
  final Widget? titleWidget;
  final Color? backgroundColor;
  final bool isScrollable;
  const AlertDialogWidget({
    super.key,
    this.actionWidgets,
    this.contentWidget,
    this.titleWidget,
    this.backgroundColor,
    this.isScrollable = false,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: backgroundColor,
      scrollable: isScrollable,
      titlePadding: EdgeInsets.fromLTRB(
        18,
        16,
        18,
        16,
      ),
      contentPadding: EdgeInsets.fromLTRB(
        18,
        8,
        18,
        8,
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
      title: titleWidget,
      content: contentWidget,
      actions: actionWidgets,
      actionsAlignment: MainAxisAlignment.center,
      actionsPadding: EdgeInsets.fromLTRB(
        18,
        16,
        18,
        16,
      ),
      buttonPadding: EdgeInsets.zero,
    );
  }
}
