import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/screens/subscription/list/subscription_list_screen_controller.dart';
import 'package:waka/ui/widgets/core_widgets/buttons.dart';
import 'package:waka/ui/widgets/core_widgets/other_widgets.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';

class SubscriptionListScreen extends StatelessWidget {
  const SubscriptionListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double sidePadding = 35;
    return GetBuilder<SubscriptionListScreenController>(
      init: SubscriptionListScreenController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(title: Text('Subscription')),
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: const VerticalGap(41)),
            SliverToBoxAdapter(
              child: SidePaddedWidget(
                padding: sidePadding,
                child: Text(
                  'Starter plan',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
              ),
            ),
            SliverToBoxAdapter(child: const VerticalGap(15)),
            SliverList.separated(
              itemBuilder: (context, index) {
                final plan = controller.plans[index];
                final isSelected = controller.selectedPlan['id'] == plan['id'];
                return SidePaddedWidget(
                  padding: sidePadding,
                  child: CardWidget(
                    padding: EdgeInsets.zero,
                    backgroundColor:
                        isSelected ? Color(0xFFE3FFF1) : Colors.white,
                    child: RawButtonWidget(
                      onTap: () => controller.onPlanItemTap(plan),
                      borderRadiusValue: 16,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const VerticalGap(16),
                            Row(
                              children: [
                                isSelected
                                    ? Container(
                                        height: 22,
                                        width: 22,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: AppColor.primary,
                                        ),
                                      )
                                    : Container(
                                        height: 22,
                                        width: 22,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.white,
                                          border: Border.all(
                                            color: Color(0xFFB0B0B0),
                                          ),
                                        ),
                                      ),
                                HorizontalGap(17),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        plan['name'],
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        plan['details'],
                                        style: TextStyle(
                                          color: AppColor.grayText,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            VerticalGap(12),
                            Divider(),
                            VerticalGap(6),
                            Text(
                              'List of services',
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            VerticalGap(9),
                            ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                final planService = plan['services'][index];
                                final isEnabled =
                                    planService['is_enabled'] == true;
                                return Row(
                                  children: [
                                    Container(
                                      height: 22,
                                      width: 22,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: isEnabled
                                            ? AppColor.selectedState
                                            : Color(0xFF909090),
                                        border: isEnabled
                                            ? null
                                            : Border.all(
                                                color: Color(0xFFB0B0B0),
                                              ),
                                      ),
                                      child: Icon(
                                        isEnabled ? Icons.check : Icons.close,
                                        size: 15,
                                        color: Colors.white,
                                      ),
                                    ),
                                    HorizontalGap(15),
                                    Expanded(
                                      child: Text(
                                        planService['name'],
                                        style: isEnabled
                                            ? TextStyle(
                                                color: AppColor.primary,
                                                fontWeight: FontWeight.w700,
                                              )
                                            : TextStyle(
                                                color: AppColor.grayText,
                                              ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                              separatorBuilder: (context, index) =>
                                  VerticalGap(15),
                              itemCount: plan['services'].length ?? 0,
                            ),
                            const VerticalGap(16),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) => const VerticalGap(25),
              itemCount: controller.plans.length,
            ),
            SliverToBoxAdapter(child: const VerticalGap(35)),
            if (controller.selectedPlan.isNotEmpty)
              SliverToBoxAdapter(
                child: SidePaddedWidget(
                  padding: sidePadding,
                  child: Row(
                    children: [
                      Text(
                        'Total',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Spacer(),
                      Text(
                        controller.selectedPlan['amount'] == 0
                            ? 'Free'
                            : 'N ${controller.selectedPlan['amount']}/ Month',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            if (controller.selectedPlan.isNotEmpty)
              SliverToBoxAdapter(child: const VerticalGap(15)),
            if (controller.selectedPlan.isNotEmpty)
              SliverToBoxAdapter(
                child: SidePaddedWidget(padding: sidePadding, child: Divider()),
              ),
            SliverToBoxAdapter(child: const VerticalGap(15)),
            SliverToBoxAdapter(
              child: SidePaddedWidget(
                padding: sidePadding,
                child: const Text(
                  '🔒 Guaranteed to be safe & Secure, ensuring that all transactions are protected with highest level of security',
                  style: TextStyle(color: AppColor.grayText),
                ),
              ),
            ),
            SliverToBoxAdapter(child: const VerticalGap(35)),
            if (controller.selectedPlan.isNotEmpty)
              SliverToBoxAdapter(
                child: Center(
                  child: TextButtonWidget(
                    text: controller.isFree ? 'Subscribe' : 'Pay now',
                    onTap: controller.onPayNowButtonTap,
                  ),
                ),
              ),
            SliverToBoxAdapter(child: const ScreenBottomGap()),
            SliverToBoxAdapter(
              child: VerticalGap(context.mediaQueryViewPadding.bottom),
            ),
          ],
        ),
      ),
    );
  }
}
