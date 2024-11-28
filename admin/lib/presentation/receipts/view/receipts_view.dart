import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/horizontal_seperator.dart';
import 'package:easybook/presentation/common/widgets/shimmers.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:easybook/presentation/resources/date_fromatter.dart';
import 'package:easybook/presentation/resources/routes_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ionicons/ionicons.dart';

import '../../../domain/models/backend_models.dart';
import '../../analysis/view/analysis_view.dart';
import '../../common/widgets/app_list_tile.dart';
import '../../common/widgets/items_sliding_selector.dart';
import '../../common/widgets/reservation_item_builder.dart';
import '../../resources/color_manager.dart';
import '../../resources/constants_manager.dart';
import '../cubit/receipts_cubit.dart';
import '../cubit/receipts_states.dart';

class ReceiptsView extends StatelessWidget {
  const ReceiptsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReceiptsCubit(
        instance(),
        instance(),
        instance(),
      )
        ..getBranches()
        ..getReceipts(),
      child: const _ReceiptsViewBuilder(),
    );
  }
}

class _ReceiptsViewBuilder extends StatelessWidget {
  const _ReceiptsViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReceiptsCubit, ReceiptsStates>(
      builder: (context, state) {
        final cubit = ReceiptsCubit.get(context);
        return Scaffold(
          /* -------------------------------------------------------------------------- */
          /*                                   App Bar                                  */
          /* -------------------------------------------------------------------------- */
          /* -------------------------------------------------------------------------- */
          /*                                    Body                                    */
          /* -------------------------------------------------------------------------- */
          body: RefreshIndicator(
            onRefresh: () async {
              cubit.onRefresh();
            },
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverAppBar(
                    title: Text(AppStrings.amountProcess.tr()),
                  ),
                ),
                SliverToBoxAdapter(child: AppSize.s40.height),

                /* -------------------------------------------------------------------------- */
                /*                                 Date Filter                                */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverToBoxAdapter(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                          maxWidth: AppConstants.maxScreenWidth.w),
                      child: Row(
                        children: [
                          Expanded(
                            child: DateButtonPicker(
                              title: AppStrings.from.tr(),
                              current: cubit.fromDate,
                              onChange: cubit.updateStartDate,
                            ),
                          ),
                          AppSize.s20.width,
                          Expanded(
                            child: DateButtonPicker(
                              title: AppStrings.to.tr(),
                              current: cubit.toDate,
                              onChange: cubit.updateEndDate,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: AppSize.s20.height),
                /* -------------------------------------------------------------------------- */
                /*                               Branch Selector                              */
                /* -------------------------------------------------------------------------- */

                SliverToBoxAdapter(
                  child: ConditionalBuilder(
                    condition: cubit.loadingBranches,
                    builder: (context) => Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppPadding.p15,
                        horizontal: AppPadding.p15,
                      ),
                      child: ShimmerHelpers.getFieldShimmer(
                          borderRadius: AppSize.s40),
                    ),
                    fallback: (context) => SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppPadding.p15,
                        horizontal: AppPadding.p15,
                      ),
                      scrollDirection: Axis.horizontal,
                      child: ItemsSlidingSelector<Branch>(
                        children: cubit.availableBranches,
                        selected: cubit.selectedBranch,
                        onChange: cubit.onSelectBranch,
                        textBuilder: (b) => b.name,
                        selectAll: cubit.selectedBranch == null,
                        onSelectAll: () => cubit.onSelectBranch(null),
                      ),
                    ),
                  ),
                ),

                if (!cubit.loadingReceipts && cubit.receipts.isEmpty)
                  SliverToBoxAdapter(
                    child: Column(
                      children: [
                        AppSize.s50.height,
                        Icon(
                          Icons.tag,
                          size: AppSize.s50,
                          color: ColorManager.grey2,
                        ),
                        AppSize.s20.height,
                        Text(
                          AppStrings.noReceipts.tr(),
                          style: context.textTheme.labelMedium,
                        ),
                      ],
                    ),
                  ),

                SliverToBoxAdapter(child: AppSize.s20.height),

                // /* -------------------------------------------------------------------------- */
                // /*                                 Search Bar                                 */
                // /* -------------------------------------------------------------------------- */
                // SliverPadding(
                //   padding:
                //       const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                //   sliver: SliverToBoxAdapter(
                //     child: TextField(
                //       onChanged: cubit.onTextSearch,
                //       decoration: InputDecoration(
                //         prefixIcon: const Icon(Ionicons.search_outline),
                //         labelText: AppStrings.search.tr(),
                //         hintText: AppStrings.searchHere.tr(),
                //         // suffixIcon: IconButton(
                //         //   onPressed: () {},
                //         //   icon: SvgPicture.asset(
                //         //     SvgAssets.filter,
                //         //     height: AppSize.s25,
                //         //     fit: BoxFit.contain,
                //         //   ),
                //         // ),
                //       ),
                //     ),
                //   ),
                // ),
                // SliverToBoxAdapter(child: AppSize.s10.height),

                /* -------------------------------------------------------------------------- */
                /*                              Receipts Builder                             */
                /* -------------------------------------------------------------------------- */

                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverGrid.builder(
                    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: AppConstants.maxScreenWidth.w,
                      crossAxisSpacing: AppSize.s10,
                      mainAxisSpacing: AppSize.s10,
                      childAspectRatio: 3.spMax,
                    ),
                    itemCount: cubit.loadingReceipts
                        ? cubit.receipts.length + 4
                        : cubit.receipts.length,
                    itemBuilder: (context, index) {
                      /* ----------------------------- Loading Handler ---------------------------- */
                      if (index >= cubit.receipts.length) {
                        return ShimmerHelpers.listTileLoading();
                      }

                      if (index == cubit.receipts.length - 1) {
                        cubit.getReceipts();
                      }

                      /* ------------------------------ View Builder ------------------------------ */
                      return GestureDetector(
                        onTap: () => context.push(Routes.ticket,
                            extra: cubit.receipts[index]),
                        child: _ReceiptItemBuilder(
                          receipt: cubit.receipts[index],
                        ),
                      );
                    },
                  ),
                ),
                SliverSafeArea(
                    sliver: SliverToBoxAdapter(child: AppSize.s10.height)),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ReceiptItemBuilder extends StatelessWidget {
  const _ReceiptItemBuilder({super.key, required this.receipt});
  final OrderReceipt receipt;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppPadding.p10),
      decoration: BoxDecoration(
        border: Border.all(color: ColorManager.offWhite),
        borderRadius: BorderRadius.circular(AppSize.s20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ServiceIconSigma(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "PDF",
                    style: context.textTheme.titleLarge?.copyWith(
                      color: ColorManager.red,
                    ),
                  ),
                ),
              ),
              AppSize.s10.width,
              /* -------------------------------------------------------------------------- */
              /*                                   Details                                  */
              /* -------------------------------------------------------------------------- */
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.location_on_rounded,
                          size: AppSize.s20,
                          color: ColorManager.grey2,
                        ),
                        AppSize.s5.width,
                        Expanded(
                          child: Text(
                            (receipt.order?.branch?.name).orEmpty(),
                            maxLines: 1,
                            style: context.textTheme.labelMedium,
                          ),
                        ),
                      ],
                    ),
                    AppSize.s5.height,
                    Row(
                      children: [
                        Icon(
                          Icons.payment,
                          size: AppSize.s20,
                          color: ColorManager.grey2,
                        ),
                        AppSize.s5.width,
                        Expanded(
                          child: Text(
                            (AppConstants.isArabic
                                    ? receipt.order?.paymentMethod?.arName
                                    : receipt.order?.paymentMethod?.enName)
                                .orEmpty(),
                            maxLines: 1,
                            style: context.textTheme.labelMedium,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              AppSize.s10.width,

              /* -------------------------------------------------------------------------- */
              /*                                    Value                                   */
              /* -------------------------------------------------------------------------- */
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    SvgPicture.asset(
                      SvgAssets.coin,
                      height: AppSize.s20,
                    ),
                    AppSize.s5.height,
                    Text(
                      "${receipt.totalPayment} ${AppStrings.sar.tr()}",
                      style: context.textTheme.headlineSmall,
                    ),
                    AppSize.s5.height,
                    Text(
                      AppStrings.totalRevenue.tr(),
                      style: context.textTheme.labelMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
          AppSize.s10.height,
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              _TagItemBuilder(
                value: IntlFormatter.dateFormat(receipt.generatedAt),
              ),
              AppSize.s10.width,
              _TagItemBuilder(
                value: IntlFormatter.timeFormat(receipt.generatedAt),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TagItemBuilder extends StatelessWidget {
  const _TagItemBuilder({super.key, required this.value});
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.p20,
        vertical: AppPadding.p2,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSize.s10),
        color: ColorManager.grey1,
      ),
      child: Text(
        value,
        style: context.textTheme.bodyMedium,
      ),
    );
  }
}
