import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:waka/ui/constants/ui_constants.dart';
import 'package:waka/ui/widgets/core_widgets/other_widgets.dart';

class CoreWidget {
  static PagedChildBuilderDelegate<ItemType>
      pagedChildBuilderDelegate<ItemType>({
    required Widget Function(BuildContext context, ItemType item, int index)
        itemBuilder,
    Widget Function(BuildContext context)? errorIndicatorBuilder,
    Widget Function(BuildContext context)? noItemFoundIndicatorBuilder,
    Widget Function(BuildContext context)? firstPageLoadingIndicatorBuilder,
    Widget Function(BuildContext context)? newPageLoadingIndicatorBuilder,
    String errorMessage = AppUIConstants.somethingWentWrongMessage,
  }) {
    final firstPageProgressIndicatorBuilder =
        firstPageLoadingIndicatorBuilder ??
            (context) => const Center(child: CircularProgressIndicator());
    final newPageProgressIndicatorBuilder = newPageLoadingIndicatorBuilder ??
        (context) => const Center(child: CircularProgressIndicator());
    final pageErrorIndicatorBuilder = errorIndicatorBuilder ??
        (context) => ErrorPaginationWidget(errorMessage: errorMessage);
    final noItemsFoundIndicatorBuilder = noItemFoundIndicatorBuilder ??
        (context) => ErrorPaginationWidget(errorMessage: errorMessage);
    return PagedChildBuilderDelegate<ItemType>(
      itemBuilder: itemBuilder,
      firstPageErrorIndicatorBuilder: pageErrorIndicatorBuilder,
      newPageErrorIndicatorBuilder: pageErrorIndicatorBuilder,
      noItemsFoundIndicatorBuilder: noItemsFoundIndicatorBuilder,
      firstPageProgressIndicatorBuilder: firstPageProgressIndicatorBuilder,
      newPageProgressIndicatorBuilder: newPageProgressIndicatorBuilder,
      animateTransitions: true,
      transitionDuration: const Duration(milliseconds: 200),
    );
  }
}
