import 'package:expandable_page_view/expandable_page_view.dart';
import 'package:flutter/material.dart';

import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';

class ExpandableScaffoldPageBuilder extends StatelessWidget {
  const ExpandableScaffoldPageBuilder({
    super.key,
    this.controller,
    this.scrollController,
    this.alignment,
    this.header,
    this.fixedPageHeader,
    this.bottomNavigationBar,
    required this.children,
  });
  final PageController? controller;
  final ScrollController? scrollController;
  final Alignment? alignment;
  final List<Widget>? header;
  final List<Widget>? fixedPageHeader;
  final List<Widget> children;
  final Widget? bottomNavigationBar;
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        /* ---------------------------- Bacground Builder --------------------------- */
        Container(
          padding: const EdgeInsets.symmetric(horizontal: AppPadding.p20),
          decoration: const BoxDecoration(
            color: ColorManager.lightPrimary,
          ),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          extendBodyBehindAppBar: true,
          bottomNavigationBar: bottomNavigationBar,
          appBar: AppBar(
            toolbarHeight: AppSize.s0,
            backgroundColor: Colors.transparent,
          ),
          body: Align(
            alignment: alignment ?? Alignment.bottomCenter,
            child: GestureDetector(
              onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
              child: SingleChildScrollView(
                controller: scrollController,
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                physics: const ClampingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /* -------------------------------------------------------------------------- */
                    /*                             Page Header Builder                            */
                    /* -------------------------------------------------------------------------- */
                    if (header != null) ...header!,

                    /* -------------------------------------------------------------------------- */
                    /*                                Pages Builder                               */
                    /* -------------------------------------------------------------------------- */
                    Container(
                      clipBehavior: Clip.antiAlias,
                      decoration: const BoxDecoration(
                        color: ColorManager.white,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(AppSize.s35),
                          bottom: Radius.circular(AppSize.s5),
                        ),
                      ),
                      child: Column(
                        children: [
                          /* ---------------------------- Fixed Page Header --------------------------- */
                          if (fixedPageHeader != null) ...fixedPageHeader!,
                          /* -------------------------------- Page View ------------------------------- */
                          if (children.isNotEmpty)
                            ExpandablePageView(
                              alignment: alignment ?? Alignment.bottomCenter,
                              controller: controller,
                              physics: const NeverScrollableScrollPhysics(),
                              children: children,
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
