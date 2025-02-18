import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/common/widgets/search_field.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:easybook/presentation/resources/font_manager.dart';
import 'package:easybook/presentation/resources/helpers.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../app/app_preferences.dart';
import '../../../app/constants.dart';
import '../../admin_panel/view/admin_panel_view.dart';
import '../../common/widgets/chart_builder.dart';
import '../../common/widgets/language_switcher.dart';
import '../../common/widgets/reservation_item_builder.dart';
import '../../common/widgets/shimmers.dart';
import '../../cubit/app_cubit.dart';
import '../../resources/color_manager.dart';
import '../../resources/routes_manager.dart';
import '../cubit/analysis_cubit.dart';
import '../cubit/analysis_states.dart';

class AnalysisHomeView extends StatelessWidget {
  const AnalysisHomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AnalysisHomeCubit(
        AppCubit.get(context),
        instance(),
        instance(),
        instance(),
        instance(),
      )
        ..getCounts()
        ..getReport()
        ..getTopReserations()
        ..getComingOrders(),
      child: const _AnalysisHomeViewBuilder(),
    );
  }
}

class _AnalysisHomeViewBuilder extends StatelessWidget {
  const _AnalysisHomeViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AnalysisHomeCubit, AnalysisHomeStates>(
      builder: (context, state) {
        final cubit = AnalysisHomeCubit.get(context);
        return Scaffold(
          drawer: AppCubit.get(context).isAdmin
              ? const Drawer(
                  child: AdminPanelView(),
                )
              : null,
          /* -------------------------------------------------------------------------- */
          /*                                    Body                                    */
          /* -------------------------------------------------------------------------- */
          body: RefreshIndicator(
            onRefresh: () async => {
              cubit.getCounts(force: true),
              cubit.getReport(force: true),
              cubit.getTopReserations(force: true),
              cubit.getComingOrders(force: true),
            },
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  backgroundColor: ColorManager.lightPrimary,
                  titleSpacing: AppSize.s0,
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
                SliverToBoxAdapter(child: AppSize.s20.height),
                SliverPadding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                    sliver: SliverToBoxAdapter(
                      child: GestureDetector(
                        onTap: () => context.push(Routes.search),
                        child: SearchTextField(
                          enabled: false,
                          onChanged: (_) {},
                        ),
                      ),
                    )),
                SliverToBoxAdapter(child: AppSize.s20.height),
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
                /*                                   Reports                                  */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p15),
                  sliver: SliverToBoxAdapter(
                    child: AnimatedCrossFade(
                      crossFadeState:
                          cubit.loadingReports || cubit.reports.isEmpty
                              ? CrossFadeState.showFirst
                              : CrossFadeState.showSecond,
                      duration: const Duration(milliseconds: 200),
                      firstChild: const SizedBox(),
                      secondChild: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.reports.tr(),
                            style: context.textTheme.headlineSmall,
                          ),
                          AppSize.s10.height,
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
                  ),
                ),
                SliverToBoxAdapter(child: AppSize.s30.height),
                /* -------------------------------------------------------------------------- */
                /*                                   Counts                                   */
                /* -------------------------------------------------------------------------- */
                const SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: AppPadding.p10),
                  sliver: SliverToBoxAdapter(child: _AnalysisNumbersBuilder()),
                ),
                SliverToBoxAdapter(child: AppSize.s10.height),
                /* -------------------------------------------------------------------------- */
                /*                               Top Reserations                              */
                /* -------------------------------------------------------------------------- */
                SliverPadding(
                  padding: const EdgeInsets.all(AppPadding.p15),
                  sliver: SliverToBoxAdapter(
                    child: Text(
                      AppStrings.topReservations.tr(),
                      textAlign: TextAlign.start,
                      style: context.textTheme.headlineSmall,
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: AppSize.s10.height),
                if (cubit.topReserations.isEmpty &&
                    !cubit.loadingTopReserations) ...[
                  SliverToBoxAdapter(
                    child: Center(
                      child: Text(
                        AppStrings.noOrders.tr(),
                        style: context.textTheme.labelMedium,
                      ),
                    ),
                  ),
                ],
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                  sliver: SliverGrid.extent(
                    maxCrossAxisExtent: AppConstants.maxScreenWidth.w,
                    crossAxisSpacing: AppSize.s10,
                    mainAxisSpacing: AppSize.s10,
                    childAspectRatio: 4.8.spMax,
                    children: List.generate(
                        cubit.loadingTopReserations
                            ? cubit.topReserations.length + 4
                            : cubit.topReserations.length, (index) {
                      if (index > cubit.topReserations.length - 1) {
                        return ShimmerHelpers.listTileLoading();
                      }
                      /* ------------------------------ View Builder ------------------------------ */
                      return _TopReservationBuilder(
                        reservation: cubit.topReserations[index],
                        onTap: () => cubit.openOrderDetails(
                          context,
                          cubit.topReserations[index].orderId,
                        ),
                      );
                    }),
                  ),
                ),
                SliverToBoxAdapter(child: AppSize.s20.height),

                /* -------------------------------------------------------------------------- */
                /*                             Reservation Orders                             */
                /* -------------------------------------------------------------------------- */
                if (Constants.role != UserRole.ACCOUNTANT) ...[
                  SliverPadding(
                    padding: const EdgeInsets.all(AppPadding.p15),
                    sliver: SliverToBoxAdapter(
                      child: Text(
                        "${OrderStatus.InQueue.localName} ${AppStrings.reservations.tr()}",
                        textAlign: TextAlign.start,
                        style: context.textTheme.headlineSmall,
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(child: AppSize.s10.height),
                  if (cubit.orders.isEmpty && !cubit.loadingOrders) ...[
                    SliverToBoxAdapter(
                      child: Center(
                        child: Text(
                          AppStrings.noOrders.tr(),
                          style: context.textTheme.labelMedium,
                        ),
                      ),
                    ),
                  ],
                  SliverPadding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                    sliver: SliverGrid.extent(
                      maxCrossAxisExtent: AppConstants.maxScreenWidth.w,
                      crossAxisSpacing: AppSize.s10,
                      mainAxisSpacing: AppSize.s10,
                      childAspectRatio: 4.5.spMax,
                      children: List.generate(
                          cubit.loadingOrders
                              ? cubit.orders.length + 4
                              : cubit.orders.length, (index) {
                        if (index > cubit.orders.length - 1) {
                          return ShimmerHelpers.listTileLoading();
                        }
                        /* ------------------------------ View Builder ------------------------------ */
                        return ReservationOrderListTime(
                          reservation: cubit.orders[index],
                          onTap: () => context
                              .push(
                                Routes.orderDetails,
                                extra: cubit.orders[index],
                              )
                              .then((_) => cubit.refresh()),
                        );
                      }),
                    ),
                  ),
                ],
                const SliverSafeArea(
                  sliver: SliverToBoxAdapter(
                    child: SizedBox(
                      height: AppSize.s20,
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}

class _AnalysisNumbersBuilder extends StatelessWidget {
  const _AnalysisNumbersBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AnalysisHomeCubit, AnalysisHomeStates>(
        builder: (context, state) {
      final cubit = AnalysisHomeCubit.get(context);
      return Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _ItemCountBuilder(
                  onTap: () => context.push(Routes.branches),
                  title: AppStrings.branches.tr(),
                  count: (cubit.homeAnalysis?.branchCount).orZero(),
                  icon: IconsAssets.home,
                  isLoading: cubit.loadingAnalysis,
                  background: const Color.fromARGB(255, 49, 192, 108),
                ),
              ),
              Expanded(
                child: _ItemCountBuilder(
                  onTap: () => context.push(Routes.customers),
                  title: AppStrings.customers.tr(),
                  count: (cubit.homeAnalysis?.customerCount).orZero(),
                  icon: IconsAssets.users,
                  isLoading: cubit.loadingAnalysis,
                  background: const Color.fromARGB(255, 245, 144, 61),
                ),
              ),
            ],
          ),
          AppSize.s10.height,
          Row(
            children: [
              Expanded(
                child: _ItemCountBuilder(
                  onTap: () => context.push(Routes.employees, extra: null),
                  title: AppStrings.employees.tr(),
                  count: (cubit.homeAnalysis?.employeeCount).orZero(),
                  icon: IconsAssets.users,
                  isLoading: cubit.loadingAnalysis,
                  background: const Color.fromARGB(255, 49, 192, 108),
                ),
              ),
              Expanded(
                child: _ItemCountBuilder(
                  onTap: () => context.push(Routes.services),
                  title: AppStrings.services.tr(),
                  count: (cubit.homeAnalysis?.serviceCount).orZero(),
                  icon: IconsAssets.offer,
                  isLoading: cubit.loadingAnalysis,
                  background: const Color.fromARGB(255, 245, 144, 61),
                ),
              ),
            ],
          ),
          AppSize.s10.height,
          Row(
            children: [
              Expanded(
                child: _ItemCountBuilder(
                  onTap: () => context.push(Routes.offers),
                  title: AppStrings.offers.tr(),
                  count: (cubit.homeAnalysis?.activeOffersCount).orZero(),
                  icon: IconsAssets.offer,
                  isLoading: cubit.loadingAnalysis,
                  background: const Color.fromARGB(255, 49, 192, 108),
                ),
              ),
              Expanded(
                child: _ItemCountBuilder(
                  onTap: () => context.push(Routes.sharableOffers),
                  title: AppStrings.sharableOffers.tr(),
                  count:
                      (cubit.homeAnalysis?.activeSharableOffersCount).orZero(),
                  icon: IconsAssets.offer,
                  isLoading: cubit.loadingAnalysis,
                  background: const Color.fromARGB(255, 245, 144, 61),
                ),
              ),
            ],
          ),
        ],
      );
    });
  }
}

class DateButtonPicker extends StatelessWidget {
  const DateButtonPicker(
      {super.key,
      required this.title,
      required this.current,
      required this.onChange});
  final String title;
  final DateTime current;
  final Function(DateTime) onChange;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: context.textTheme.labelMedium,
        ),
        AppSize.s5.width,
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {
              showDatePicker(
                context: context,
                initialDate: current,
                firstDate: DateTime(2000),
                lastDate: DateTime(2026),
              ).then(
                (value) {
                  if (value != null) {
                    onChange(value);
                  }
                },
              );
            },
            icon: Image.asset(
              IconsAssets.calendar,
              color: ColorManager.primary,
              height: AppSize.s20,
            ),
            label: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppPadding.p10),
              child: FittedBox(
                child: Text(
                  current.localFormat,
                  style: context.theme.outlinedButtonTheme.style?.textStyle
                      ?.resolve({})?.copyWith(fontSize: FontSize.s15),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                           Top Reservation Builder                          */
/* -------------------------------------------------------------------------- */
class _TopReservationBuilder extends StatelessWidget {
  const _TopReservationBuilder(
      {super.key, required this.reservation, this.onTap});
  final TopReservation reservation;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: const ServiceIconSigma(),
      title: Text((reservation.customer?.name).orEmpty()),
      subtitle: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("${reservation.totalPrice} ${AppStrings.sar.tr()}"),
        ],
      ),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                               Header Builder                               */
/* -------------------------------------------------------------------------- */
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
                  child: InkWell(
                    onTap: () => DialogsHelper.showEditFieldDialog(context,
                        initialValue: instance<AppPreferences>().name,
                        title: AppStrings.editName.tr(),
                        onConfirm: (value) {}),
                    child: Text(
                      "${AppStrings.welcome.tr()} ${instance<AppPreferences>().name}",
                      textAlign: TextAlign.start,
                      style: context.textTheme.headlineMedium,
                    ),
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
          /*                                Report Button                               */
          /* -------------------------------------------------------------------------- */

          if (Constants.role == UserRole.ADMIN ||
              Constants.role == UserRole.SUPERADMIN ||
              Constants.role == UserRole.ACCOUNTANT)
            IconButton(
              onPressed: () => context.push(Routes.reportView),
              icon: Icon(
                Icons.bar_chart_rounded,
                size: AppSize.s35,
                color: ColorManager.primary,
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

/* -------------------------------------------------------------------------- */
/*                             Ietm Count Builder                             */
/* -------------------------------------------------------------------------- */
class _ItemCountBuilder extends StatelessWidget {
  const _ItemCountBuilder({
    super.key,
    required this.title,
    required this.count,
    required this.icon,
    required this.background,
    required this.isLoading,
    this.onTap,
  });
  final String title;
  final int count;
  final String icon;
  final Color background;
  final bool isLoading;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      shape: const RoundedRectangleBorder(
          side: BorderSide(color: ColorManager.transparent)),
      leading: CircleAvatar(
        backgroundColor: background,
        child: Padding(
          padding: const EdgeInsets.all(AppPadding.p8),
          child: Image.asset(
            icon,
            fit: BoxFit.contain,
            color: ColorManager.white,
          ),
        ),
      ),
      title: isLoading
          ? SizedBox(
              height: AppSize.s5,
              child: ShimmerHelpers.getTextShimmer(width: AppSize.s50),
            )
          : Text(count.toString()),
      subtitle: Text(title),
    );
  }
}
