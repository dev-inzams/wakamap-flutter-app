import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:waka/models/api_responses/notification_details.dart';
import 'package:waka/ui/screens/home_navigator/notification/notification_screen_controller.dart';
import 'package:waka/ui/widgets/core_widgets/buttons.dart';
import 'package:waka/ui/widgets/core_widgets/core_widgets.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NotificationScreenController>(
      init: NotificationScreenController(),
      builder: (controller) => Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async =>
                    controller.notificationsPagingController.refresh(),
                child: PagedListView.separated(
                  padding: EdgeInsets.only(
                    top: 30,
                    bottom: context.mediaQueryViewPadding.bottom + 30,
                  ),
                  pagingController: controller.notificationsPagingController,
                  builderDelegate: CoreWidget.pagedChildBuilderDelegate<
                      AppNotificationDetails>(
                    itemBuilder: (context, notification, index) =>
                        SidePaddedWidget(
                      padding: 24,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: notification.isRead
                              ? Color(0xFFEAEAEA)
                              : Color(0xFFE3FFF1),
                          boxShadow: [
                            BoxShadow(
                              offset: Offset(0, 2),
                              blurRadius: 2,
                              color: Colors.black.withValues(alpha: 0.25),
                            ),
                          ],
                        ),
                        child: RawButtonWidget(
                          onTap: () =>
                              controller.onNotificationTap(notification),
                          borderRadiusValue: 15,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const VerticalGap(13),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 13),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      height: 44,
                                      width: 44,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child:
                                          Icon(Icons.notifications_on_outlined),
                                    ),
                                    const HorizontalGap(13),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            notification.title,
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          const VerticalGap(3),
                                          Text(
                                            notification.message,
                                            style: TextStyle(
                                              color: Color(0xFF8E8E8E),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              /*                                 const VerticalGap(5),
                                  Align(
                                    alignment: AlignmentDirectional.centerEnd,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12),
                                      child: Text(
                                        notification.dateTime
                                            .formatted('dd MMM, hh:mm a'),
                                        style: TextStyle(
                                            fontSize: 12,
                                            color: Color(0xFF8A8A8A)),
                                      ),
                                    ),
                                  ), */
                              const VerticalGap(5),
                            ],
                          ),
                        ),
                      ),
                    ),
                    noItemFoundIndicatorBuilder: (context) => Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.notifications_outlined,
                          size: 48,
                        ),
                        const VerticalGap(10),
                        Text(
                          'dis list na currently empty',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  separatorBuilder: (context, index) => const VerticalGap(10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
