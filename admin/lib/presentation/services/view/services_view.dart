import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/common/widgets/shimmers.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/font_manager.dart';
import 'package:easybook/presentation/resources/routes_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../common/widgets/header_report_builder.dart';
import '../cubit/services_cubit.dart';
import '../cubit/services_states.dart';

class ServicesView extends StatelessWidget {
  const ServicesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ServicesCubit(instance(), instance(), instance(), instance())
            ..getServices()
            ..getReport(),
      child: const _ServicesViewBuilder(),
    );
  }
}

class _ServicesViewBuilder extends StatelessWidget {
  const _ServicesViewBuilder();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ServicesCubit, ServicesStates>(
        builder: (context, state) {
      final cubit = ServicesCubit.get(context);
      return Scaffold(
        /* -------------------------------------------------------------------------- */
        /*                                    Body                                    */
        /* -------------------------------------------------------------------------- */
        body: RefreshIndicator(
          onRefresh: () async {
            cubit
              ..getServices()
              ..getReport();
          },
          child: CustomScrollView(
            slivers: [
              /* -------------------------------------------------------------------------- */
              /*                                   App Bar                                  */
              /* -------------------------------------------------------------------------- */
              SliverAppBar(
                title: Text(AppStrings.services.tr()),
                actions: Constants.role == UserRole.ACCOUNTANT ||
                        Constants.role == UserRole.ARTISTMANAGER
                    ? null
                    : [
                        IconButton(
                          onPressed: () => context.push(
                            Routes.addService,
                            extra: cubit.onCreateService,
                          ),
                          icon: SvgPicture.asset(SvgAssets.sparkle),
                        ),
                      ],
              ),
              SliverToBoxAdapter(child: AppSize.s20.height),

              // /* -------------------------------------------------------------------------- */
              // /*                                Search Field                                */
              // /* -------------------------------------------------------------------------- */
              // SliverToBoxAdapter(
              //   child: TextField(
              //     decoration: InputDecoration(
              //       hintText: AppStrings.searchHere.tr(),
              //       labelText: AppStrings.search.tr(),
              //       prefixIcon: const Icon(Icons.search),
              //       suffixIcon: IconButton(
              //         onPressed: () {},
              //         icon: SvgPicture.asset(
              //           SvgAssets.filter,
              //           height: AppSize.s25,
              //           fit: BoxFit.contain,
              //         ),
              //       ),
              //     ),
              //   ),
              // ),

              SliverToBoxAdapter(
                child: ExpantionReportBuilder(
                  isLoading: cubit.loadingRepoort,
                  title: AppStrings.totalRevenue.tr(),
                  value: (cubit.servicesReport?.totalRevenue).orEmpty(),
                  children: [
                    for (var item in cubit.servicesReport?.services ?? [])
                      _ReportServiceBuilder(service: item)
                  ],
                ),
              ),

              SliverToBoxAdapter(child: AppSize.s30.height),
              /* -------------------------------------------------------------------------- */
              /*                                 List Title                                 */
              /* -------------------------------------------------------------------------- */
              SliverToBoxAdapter(
                child: Text(
                  AppStrings.availableServices.tr(),
                  style: context.textTheme.headlineSmall,
                ),
              ),

              SliverToBoxAdapter(child: AppSize.s20.height),

              /* -------------------------------------------------------------------------- */
              /*                              Services Builder                              */
              /* -------------------------------------------------------------------------- */
              if (!cubit.loadingServices && cubit.availableServices.isEmpty)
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
                        AppStrings.noServices.tr(),
                        style: context.textTheme.labelMedium,
                      ),
                    ],
                  ),
                ),
              SliverGrid.extent(
                maxCrossAxisExtent: AppSize.s100,
                crossAxisSpacing: AppSize.s30,
                mainAxisSpacing: AppSize.s15,
                childAspectRatio: 0.63.spMax,
                children: List.generate(
                  cubit.loadingServices
                      ? cubit.availableServices.length + 6
                      : cubit.availableServices.length,
                  (index) => index > cubit.availableServices.length - 1
                      ? ShimmerHelpers.getServiceItemShimmer()
                      : _ServiceItemBuilder(
                          service: cubit.availableServices[index],
                          onTap: () => context.push(
                            Routes.editService,
                            extra: [
                              cubit.availableServices[index],
                              cubit.onEditService,
                            ],
                          ),
                          onDelete: () => cubit.onDeleteService(
                              context, cubit.availableServices[index]),
                          onToggleActive: (val) => cubit.onToggleServiceActive(
                              cubit.availableServices[index], val),
                        ),
                ),
              ),
              SliverSafeArea(
                sliver: SliverToBoxAdapter(child: AppSize.s10.height),
              ),
            ]
                .map(
                  (child) => SliverPadding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppPadding.p15,
                    ),
                    sliver: child,
                  ),
                )
                .toList(),
          ),
        ),
      );
    });
  }
}

class _ReportServiceBuilder extends StatelessWidget {
  const _ReportServiceBuilder({required this.service});
  final ServiceReport service;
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
          SvgAssets.sparkle,
          height: AppSize.s30,
        ),
      ),
      title: Text(service.enName),
      subtitle: Text(
          "${AppStrings.usage.tr()} ${service.usagecount}, ${AppStrings.customers.tr()} ${service.customercount}"),
      trailing: Text(
        "${service.totalrevenue} ${AppStrings.sar.tr()}",
        style: context.textTheme.titleLarge,
      ),
    );
  }
}

class _ServiceItemBuilder extends StatelessWidget {
  const _ServiceItemBuilder({
    required this.service,
    required this.onTap,
    this.onDelete,
    this.onToggleActive,
  });
  final SystemService service;
  final VoidCallback onTap;
  final VoidCallback? onDelete;
  final ValueChanged<bool>? onToggleActive;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSize.s10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: AppPadding.p30),
                decoration: BoxDecoration(
                  color: ColorManager.offWhite,
                  borderRadius: BorderRadius.circular(AppSize.s10),
                  image: DecorationImage(
                    image: CachedNetworkImageProvider(service.imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              if (onDelete != null)
                Positioned(
                  top: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: onDelete,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.red.withValues(alpha: 0.85),
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(AppSize.s10),
                          bottomLeft: Radius.circular(AppSize.s10),
                        ),
                      ),
                      child: const Icon(Icons.delete,
                          color: Colors.white, size: AppSize.s20),
                    ),
                  ),
                ),
            ],
          ),
          AppSize.s10.height,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppPadding.p2),
            child: Text(
              service.arName,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.bodyMedium?.copyWith(
                fontFamily: FontConstants.cairo,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppPadding.p2),
            child: Text(
              service.enName,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.bodyMedium,
            ),
          ),
          if (onToggleActive != null)
            CupertinoSwitch(
              value: service.isActive ?? true,
              onChanged: onToggleActive,
              activeTrackColor: ColorManager.primary,
            ),
        ],
      ),
    );
  }
}
