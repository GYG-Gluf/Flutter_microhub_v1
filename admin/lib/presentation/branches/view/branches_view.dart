import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_preferences.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/shimmers.dart';
import 'package:easybook/presentation/cubit/app_cubit.dart';
import 'package:easybook/presentation/branches/widgets/branch_item_builder.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/routes_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ionicons/ionicons.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/app_enums.dart';
import '../../../domain/models/backend_models.dart';
import '../../admin_panel/view/admin_panel_view.dart';
import '../../analysis/view/analysis_view.dart';
import '../../common/widgets/header_report_builder.dart';
import '../../resources/helpers.dart';
import '../create_branch/view/create_branch_view.dart';
import '../edit_branch/view/edit_branch_view.dart';
import '../../common/widgets/chart_builder.dart';
import '../../common/widgets/horizontal_seperator.dart';
import '../../common/widgets/language_switcher.dart';
import '../cubit/branches_cubit.dart';
import '../cubit/branches_states.dart';

class BranchesView extends StatelessWidget {
  const BranchesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BranchesCubit(
        AppCubit.get(context),
        instance(),
        instance(),
      )
        ..getBranches()
        ..getReport(),
      child: const _HomeViewBuilder(),
    );
  }
}

class _HomeViewBuilder extends StatelessWidget {
  const _HomeViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BranchesCubit, BranchesStates>(
      builder: (context, state) {
        final cubit = BranchesCubit.get(context);
        return Scaffold(
          body: RefreshIndicator(
            onRefresh: () async => cubit
              ..getReport()
              ..getBranches(),
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  backgroundColor: ColorManager.lightPrimary,
                  titleSpacing: AppSize.s0,
                  automaticallyImplyLeading: true,
                  toolbarHeight: AppSize.s100.h,
                  title: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                    child: AppLanguageSwitch(
                      isArabic: AppCubit.get(context).isArabic,
                      onSwitchLanguage: AppCubit.get(context).onSwitchLanguage,
                    ),
                  ),
                  bottom: PreferredSize(
                    preferredSize: const Size.fromHeight(AppSize.s70),
                    child: _HeaderBuilder(
                      onLogout: (context) => DialogsHelper.showActionConfirm(
                        context,
                        message: AppStrings.logout.tr(),
                        onConfirm: () =>
                            AppCubit.get(context).onLogout(context),
                      ),
                    ),
                  ),
                ),

                // /* -------------------------------------------------------------------------- */
                // /*                                   Reports                                  */
                // /* -------------------------------------------------------------------------- */
                // SliverToBoxAdapter(
                //   child: Wrap(
                //     alignment: WrapAlignment.center,
                //     spacing: AppSize.s10,
                //     runSpacing: AppSize.s10,
                //     children: List.generate(
                //       4,
                //       (index) {
                //         /* ----------------------------- Loading Handler ---------------------------- */
                //         if (index > cubit.reports.length - 1) {
                //           return ShimmerHelpers.getBoxShimmer(
                //             width: AppSize.s1,
                //             height: AppSize.s1,
                //             borderRadius: AppSize.s15,
                //           );
                //         }
                //         /* ----------------------------- Branch Builder ---------------------------- */
                //         return AppPieChart(
                //           percent: cubit.reports[index].percent,
                //           color: cubit.reports[index].color,
                //           label: cubit.reports[index].label,
                //         );
                //       },
                //     ),
                //   ),
                // ),

                /* -------------------------------------------------------------------------- */
                /*                         Select Branch Builder Title                        */
                /* -------------------------------------------------------------------------- */
                SliverToBoxAdapter(child: AppSize.s20.height),
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverToBoxAdapter(
                    child: Row(
                      children: [
                        /* --------------------------- Select Branch Text --------------------------- */
                        Expanded(
                          child: Text(
                            AppStrings.selectBranch.tr(),
                            style: context.textTheme.headlineSmall,
                          ),
                        ),
                        /* ---------------------------- Add Branch Button --------------------------- */
                        if (cubit.canAddBranch)
                          TextButton(
                            onPressed: () => showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              useSafeArea: true,
                              isDismissible: false,
                              barrierColor: ColorManager.primary,
                              builder: (context) => CreateBranchView(
                                onCreateBranch: cubit.onAddBranch,
                              ),
                            ),
                            child: Text(AppStrings.addBranch.tr()),
                          ),
                      ],
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: HorizontalSeperator()),

                /* -------------------------------------------------------------------------- */
                /*                             Phone Number Field                             */
                /* -------------------------------------------------------------------------- */

                SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppPadding.p15,
                    vertical: AppPadding.p15,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: TextFormField(
                      keyboardType: TextInputType.phone,
                      controller: cubit.searchController,
                      onChanged: (value) =>
                          cubit.onClientPhoneChanged(context, value),
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(9),
                      ],
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        labelText: AppStrings.phoneNumber.tr(),
                        hintText: AppStrings.phoneNumber.tr(),
                        suffixIcon: IconButton(
                          onPressed: () => cubit.getCustomer(context),
                          icon: const Icon(
                            Ionicons.search,
                            color: ColorManager.primary,
                          ),
                        ),
                        prefix: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              CupertinoIcons.phone,
                              color: ColorManager.grey2,
                            ),
                            Text("+966 "),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                /* -------------------------------------------------------------------------- */
                /*                                 Date Filter                                */
                /* -------------------------------------------------------------------------- */
                if (cubit.seeReports) ...[
                  SliverToBoxAdapter(child: AppSize.s20.height),
                  SliverPadding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                    sliver: SliverToBoxAdapter(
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
                ],

                /* -------------------------------------------------------------------------- */
                /*                                   Revenue                                  */
                /* -------------------------------------------------------------------------- */
                if (Constants.role != UserRole.COORDINATOR &&
                    Constants.role != UserRole.ARTISTMANAGER) ...[
                  SliverToBoxAdapter(child: AppSize.s20.height),
                  /* -------------------------------------------------------------------------- */
                  /*                                   Report                                   */
                  /* -------------------------------------------------------------------------- */
                  SliverPadding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                    sliver: SliverToBoxAdapter(
                      child: ExpantionReportBuilder(
                        isLoading: cubit.loadingRepoort,
                        title: AppStrings.totalDeposits.tr(),
                        value: (cubit.totalDeposit).toString(),
                        children: [
                          for (var item in cubit.branchesReport)
                            _BranchReportBuilder(
                              report: item,
                              value: item.totalDeposits.toString(),
                            )
                        ],
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(child: AppSize.s10.height),
                  SliverPadding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                    sliver: SliverToBoxAdapter(
                      child: ExpantionReportBuilder(
                        isLoading: cubit.loadingRepoort,
                        title: AppStrings.totalRemaining.tr(),
                        value: (cubit.totalRemaining).toString(),
                        color: ColorManager.red,
                        children: [
                          for (var item in cubit.branchesReport)
                            _BranchReportBuilder(
                              report: item,
                              value: item.totalRemaining.toString(),
                            )
                        ],
                      ),
                    ),
                  ),
                ],

                SliverToBoxAdapter(child: AppSize.s30.height),
                /* ------------------------------------ - ----------------------------------- */
                /* ------------------------------------ - ----------------------------------- */
                /* ------------------------------------ - ----------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  /* -------------------------------------------------------------------------- */
                  /*                              Branches Builder                              */
                  /* -------------------------------------------------------------------------- */
                  sliver: SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: AppSize.s300,
                      mainAxisSpacing: 5.0,
                      crossAxisSpacing: 5.0,
                      childAspectRatio: 1.2,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (BuildContext context, int index) {
                        /* ----------------------------- Loading Handler ---------------------------- */
                        if (index > cubit.branches.length - 1) {
                          return ShimmerHelpers.getBoxShimmer(
                            width: AppSize.s1,
                            height: AppSize.s1,
                            borderRadius: AppSize.s15,
                          );
                        }
                        /* ----------------------------- Branch Builder ---------------------------- */
                        return BranchItemBuilder(
                          // onTap: cubit.onClickBranch,
                          onTap: (b) {
                            context.push(
                              Routes.branchDetails,
                              extra: b,
                            );
                            if (Constants.role == UserRole.COORDINATOR) {
                              context.push(
                                Routes.addReservation,
                                extra: [
                                  b,
                                  (_) {},
                                ],
                              );
                            }
                          },
                          onEdit: !cubit.canAddBranch
                              ? null
                              : (branch) => showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    useSafeArea: true,
                                    isDismissible: false,
                                    barrierColor: ColorManager.primary,
                                    builder: (context) => EditBranchView(
                                      branch: branch,
                                      onEditBranch: cubit.onEditBranch,
                                    ),
                                  ),
                          branch: cubit.branches[index],
                        );
                      },
                      childCount: cubit.loadingBranches
                          ? cubit.branches.length + 3
                          : cubit.branches.length,
                    ),
                  ),
                ),
                SliverSafeArea(
                  sliver: SliverToBoxAdapter(child: AppSize.s20.height),
                )
              ],
            ),
          ),

          /* -------------------------------------------------------------------------- */
          /*                               Floating Button                              */
          /* -------------------------------------------------------------------------- */
          // floatingActionButtonLocation:
          //     FloatingActionButtonLocation.centerDocked,
          // floatingActionButton: cubit.selectedBranch == null ||
          //         MediaQuery.of(context).viewInsets.bottom > 0
          //     ? null
          //     : FloatingActionButton.extended(
          //         extendedPadding: EdgeInsets.all(AppSize.s150.w),
          //         onPressed: () {},
          //         label: Text(
          //           AppStrings.enter.tr(),
          //         ),
          //       ),
        );
      },
    );
  }
}

class _HeaderBuilder extends StatelessWidget {
  const _HeaderBuilder({required this.onLogout});

  final Function(BuildContext) onLogout;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppPadding.p15),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /* -------------------------------------------------------------------------- */
                /*                               Welcome Message                              */
                /* -------------------------------------------------------------------------- */
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    "${AppStrings.welcome.tr()} ${instance<AppPreferences>().name}",
                    textAlign: TextAlign.start,
                    style: context.textTheme.headlineMedium,
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    (Constants.role?.name).orEmpty(),
                    textAlign: TextAlign.start,
                    style: context.textTheme.titleLarge,
                  ),
                ),
              ],
            ),
          ),
          /* -------------------------------------------------------------------------- */
          /*                                Logout Button                               */
          /* -------------------------------------------------------------------------- */
          IconButton(
            onPressed: () => onLogout(context),
            icon: SvgPicture.asset(
              SvgAssets.powerOff,
              height: AppSize.s35,
            ),
          ),
        ],
      ),
    );
  }
}

class _BranchReportBuilder extends StatelessWidget {
  const _BranchReportBuilder(
      {super.key, required this.report, required this.value});
  final BranchReport report;
  final String value;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      // isThreeLine: true,
      contentPadding: EdgeInsets.zero,
      shape: const RoundedRectangleBorder(),

      leading: Container(
        padding: const EdgeInsets.all(AppPadding.p10),
        decoration: BoxDecoration(
          color: ColorManager.grey1,
          borderRadius: BorderRadius.circular(AppSize.s10),
        ),
        child: SvgPicture.asset(
          SvgAssets.dollar,
          height: AppSize.s30,
        ),
      ),
      title: Text(report.branchName),
      subtitle: GestureDetector(
        onTap: () {
          final uri = Uri.parse(report.location);
          launchUrl(uri);
        },
        child: Text(
          AppStrings.openOnMap.tr(),
          style: context.theme.listTileTheme.subtitleTextStyle
              ?.copyWith(color: ColorManager.primary),
        ),
      ),
      trailing: Text(
        "$value ${AppStrings.sar.tr()}",
        style: context.textTheme.titleLarge,
      ),
    );
  }
}
