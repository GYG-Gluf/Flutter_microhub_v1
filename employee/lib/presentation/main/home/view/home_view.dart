import 'package:cached_network_image/cached_network_image.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/reservation_item_builder.dart';
import 'package:easybook/presentation/common/widgets/shimmers.dart';
import 'package:easybook/presentation/cubit/app_cubit.dart';
import 'package:easybook/presentation/branches/widgets/branch_item_builder.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/helpers.dart';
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

import '../../../../app/app_preferences.dart';
import '../../../../domain/models/backend_models.dart';
import '../../../branches/create_branch/view/create_branch_view.dart';
import '../../../branches/edit_branch/view/edit_branch_view.dart';
import '../../../common/widgets/chart_builder.dart';
import '../../../common/widgets/horizontal_seperator.dart';
import '../../../common/widgets/language_switcher.dart';
import '../../../receptionist_panel/view/receptionist_panel_view.dart';
import '../../../resources/constants_manager.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_states.dart';

class ArtistHomeView extends StatelessWidget {
  const ArtistHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ArtistHomeCubit(
        instance(),
        instance(),
        instance(),
        instance(),
      )
        ..getPendingOrder()
        ..getComingOrder()
        ..getEmployees()
        ..getOrdersFinancialReport(),
      child: const _ArtistHomeViewBuilder(),
    );
  }
}

class _ArtistHomeViewBuilder extends StatelessWidget {
  const _ArtistHomeViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ArtistHomeCubit, ArtistHomeStates>(
      builder: (context, state) {
        final cubit = ArtistHomeCubit.get(context);
        return Scaffold(
          drawer: !cubit.enableDrawer
              ? null
              : const Drawer(
                  child: AdminPanelView(),
                ),
          body: RefreshIndicator(
            onRefresh: () async {
              cubit
                ..getPendingOrder()
                ..getComingOrder()
                ..getEmployees()
                ..getOrdersFinancialReport();
            },
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  titleSpacing: AppSize.s0,
                  title: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                    child: AppLanguageSwitch(
                      isArabic: AppCubit.get(context).isArabic,
                      onSwitchLanguage: AppCubit.get(context).onSwitchLanguage,
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child:
                      _HeaderBuilder(onLogout: AppCubit.get(context).onLogout),
                ),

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
                /*                                  Calendar                                  */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppPadding.p15,
                    vertical: AppPadding.p15,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: EasyDateTimeLine(
                      initialDate: cubit.currentDate,
                      onDateChange: cubit.updateDate,
                      activeColor: ColorManager.primary,
                      locale: context.locale.languageCode,
                      headerProps: const EasyHeaderProps(showHeader: false),
                    ),
                  ),
                ),
                /* -------------------------------------------------------------------------- */
                /*                               Pending Orders                               */
                /* -------------------------------------------------------------------------- */
                if (Constants.role == UserRole.RECEPTIONIST) ...[
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppPadding.p15,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              AppStrings.pending.tr(),
                              style: context.textTheme.headlineSmall,
                            ),
                          ),
                          if (Constants.role != UserRole.ARTIST)
                            TextButton.icon(
                              onPressed: () => context.push(
                                Routes.addReservation,
                                extra: [null, cubit.onAddReservation],
                              ),
                              label: Text(AppStrings.addReservation.tr()),
                              icon: const Icon(CupertinoIcons.plus),
                            ),
                        ],
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(child: AppSize.s10.height),
                  if (!cubit.loadingOrders && cubit.pendingOrders.isEmpty)
                    SliverToBoxAdapter(
                      child: Center(
                        child: Text(
                          AppStrings.noOrders.tr(),
                          style: context.textTheme.labelMedium,
                        ),
                      ),
                    ),
                  SliverPadding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                    sliver: SliverGrid.builder(
                        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: AppConstants.maxScreenWidth.w,
                          crossAxisSpacing: AppSize.s10,
                          mainAxisSpacing: AppSize.s10,
                          childAspectRatio: 2.4.spMax,
                        ),
                        itemCount: cubit.loadingOrders
                            ? 4
                            : cubit.pendingOrders.length,
                        itemBuilder: (context, index) {
                          if (index > cubit.pendingOrders.length - 1) {
                            return ShimmerHelpers.getBoxShimmer(
                              width: 0,
                              height: 0,
                              borderRadius: AppSize.s20,
                            );
                          }
                          // if (!cubit.loadingOrders &&
                          //     index == cubit.pendingOrders.length - 2) {
                          //   cubit.getReservations();
                          // }

                          /* ------------------------------ View Builder ------------------------------ */
                          return ReservationOrderItemBuilder(
                            reservation: cubit.pendingOrders[index],
                            onTap: () => context.push(
                              Routes.orderDetails,
                              extra: cubit.pendingOrders[index],
                            ),
                          );
                        }),
                  ),
                  SliverToBoxAdapter(child: AppSize.s40.height),
                ],

                /* -------------------------------------------------------------------------- */
                /*                                Comming Order                               */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppPadding.p15,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: Text(
                      AppStrings.commingOrders.tr(),
                      style: context.textTheme.headlineSmall,
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: AppSize.s10.height),
                if (!cubit.loadingOrders && cubit.comingOrders.isEmpty)
                  SliverToBoxAdapter(
                    child: Center(
                      child: Text(
                        AppStrings.noOrders.tr(),
                        style: context.textTheme.labelMedium,
                      ),
                    ),
                  ),
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                  sliver: SliverGrid.builder(
                    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: AppConstants.maxScreenWidth.w,
                      crossAxisSpacing: AppSize.s10,
                      mainAxisSpacing: AppSize.s10,
                      childAspectRatio: 2.4.spMax,
                    ),
                    itemCount:
                        cubit.loadingOrders ? 4 : cubit.comingOrders.length,
                    itemBuilder: (context, index) {
                      if (index > cubit.comingOrders.length - 1) {
                        return ShimmerHelpers.getBoxShimmer(
                          width: 0,
                          height: 0,
                          borderRadius: AppSize.s20,
                        );
                      }
                      // if (!cubit.loadingOrders &&
                      //     index == cubit.comingOrders.length - 2) {
                      //   cubit.getReservations();
                      // }

                      /* ------------------------------ View Builder ------------------------------ */
                      return ReservationOrderItemBuilder(
                        reservation: cubit.comingOrders[index],
                        onTap: () => context.push(
                          Routes.orderDetails,
                          extra: cubit.comingOrders[index],
                        ),
                      );
                    },
                  ),
                ),
                SliverToBoxAdapter(child: AppSize.s30.height),
                /* -------------------------------------------------------------------------- */
                /*                              Show More Button                              */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppPadding.p10,
                    vertical: AppPadding.p20,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: OutlinedButton.icon(
                      onPressed: () => context.push(cubit.accessAllOrders
                          ? Routes.reservations
                          : Routes.orders),
                      label: Text(AppStrings.showMore.tr()),
                    ),
                  ),
                ),

                /* -------------------------------------------------------------------------- */
                /*                              Employees Builder                             */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverToBoxAdapter(
                    child: Text(
                      AppStrings.topEmployees.tr(),
                      style: context.textTheme.headlineSmall,
                    ),
                  ),
                ),
                if (!cubit.loadingEmployees && cubit.topEmployees.isEmpty)
                  SliverToBoxAdapter(
                    child: Column(
                      children: [
                        AppSize.s50.height,
                        const Icon(
                          Icons.tag,
                          size: AppSize.s50,
                          color: ColorManager.grey2,
                        ),
                        AppSize.s20.height,
                        Text(
                          AppStrings.noEmployees.tr(),
                          style: context.textTheme.labelMedium,
                        ),
                      ],
                    ),
                  ),
                SliverToBoxAdapter(child: AppSize.s20.height),
                SliverGrid.builder(
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: AppConstants.maxScreenWidth.w,
                    crossAxisSpacing: AppSize.s10,
                    mainAxisSpacing: AppSize.s10,
                    childAspectRatio: 5.spMax,
                  ),
                  itemCount:
                      cubit.loadingEmployees ? 4 : cubit.topEmployees.length,
                  itemBuilder: (context, index) {
                    /* ----------------------------- Loading Handler ---------------------------- */
                    if (index >= cubit.topEmployees.length) {
                      return ShimmerHelpers.listTileLoading();
                    }
                    /* ------------------------------ View Builder ------------------------------ */
                    return _EmployeeListTile(
                      employee: cubit.topEmployees[index],
                      onTap: () => {},
                    );
                  },
                ),
                SliverToBoxAdapter(child: AppSize.s40.height),

                /* -------------------------------------------------------------------------- */
                /*                                   Reports                                  */
                /* -------------------------------------------------------------------------- */
                if (Constants.role != UserRole.ARTIST)
                  SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppSize.s20.height,
                        if (cubit.loadingReports || cubit.reports.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              AppStrings.reports.tr(),
                              style: context.textTheme.headlineSmall,
                            ),
                          ),
                        AppSize.s20.height,
                        Center(
                          child: Wrap(
                            alignment: WrapAlignment.center,
                            spacing: AppSize.s10,
                            runSpacing: AppSize.s10,
                            children: List.generate(
                              4,
                              (index) {
                                /* ----------------------------- Loading Handler ---------------------------- */
                                if (index > cubit.reports.length - 1) {
                                  return ShimmerHelpers.getBoxShimmer(
                                    width: AppSize.s1,
                                    height: AppSize.s1,
                                    borderRadius: AppSize.s15,
                                  );
                                }
                                /* ----------------------------- Branch Builder ---------------------------- */
                                return AppPieChart(
                                  percent: cubit.reports[index].percent,
                                  color: cubit.reports[index].color,
                                  label: cubit.reports[index].label,
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                const SliverToBoxAdapter(
                  child: SafeArea(
                    top: false,
                    child: SizedBox(height: AppSize.s20),
                  ),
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
            onPressed: () => DialogsHelper.showActionConfirm(
              context,
              message: AppStrings.logout.tr(),
              onConfirm: () => onLogout(context),
            ),
            icon: SvgPicture.asset(
              SvgAssets.powerOff,
              height: AppSize.s35,
            ),
          ),

          /* -------------------------------------------------------------------------- */
          /*                               Calendar Button                              */
          /* -------------------------------------------------------------------------- */
          // if (Constants.role == UserRole.RECEPTIONIST) ...[
          //   const SizedBox(width: AppSize.s15),
          //   IconButton(
          //     onPressed: () => context.push(Routes.branchCalendar),
          //     icon: SvgPicture.asset(
          //       SvgAssets.calendarCheck,
          //       height: AppSize.s35,
          //     ),
          //   ),
          // ],
        ],
      ),
    );
  }
}

class _EmployeeListTile extends StatelessWidget {
  const _EmployeeListTile(
      {super.key, required this.employee, required this.onTap});
  final Employee employee;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      shape: const RoundedRectangleBorder(),
      contentPadding: const EdgeInsets.symmetric(horizontal: AppPadding.p20),
      leading: CircleAvatar(
        radius: AppSize.s25,
        backgroundImage: CachedNetworkImageProvider(employee.image),
      ),
      /* ---------------------------------- Title --------------------------------- */
      title: Text(employee.enName),
      /* ------------------------------- Sub- Title ------------------------------- */
      subtitle: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            SvgAssets.locationPin,
            height: AppSize.s20,
          ),
          AppSize.s5.width,
          Expanded(
            child: Text(
              (employee.branch?.name).orEmpty(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.bodyMedium,
            ),
          ),
        ],
      ),
      /* -------------------------------- Trailing -------------------------------- */
      trailing: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            employee.completedOrdersCount.toString(),
            style: context.textTheme.headlineSmall
                ?.copyWith(color: ColorManager.green),
          ),
          AppSize.s2.height,
          Text(
            AppStrings.orders.tr(),
            style: context.textTheme.labelMedium,
          ),
        ],
      ),
    );
  }
}
