import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/app_enums.dart';
import '../../../domain/models/backend_models.dart';
import '../../resources/assets_manager.dart';
import '../../resources/color_manager.dart';
import '../../resources/date_fromatter.dart';
import '../../resources/strings_manager.dart';
import '../../resources/values_manager.dart';

class ReservationsItemBuilder extends StatelessWidget {
  const ReservationsItemBuilder(
      {super.key, required this.reservation, required this.onTap});
  final Reservation reservation;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSize.s15),
          color: ColorManager.offWhite,
        ),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: SvgPicture.asset(
                SvgAssets.orderBackgroound,
                fit: BoxFit.cover,
              ),
            ),

            /* -------------------------------------------------------------------------- */
            /*                               Details Builder                              */
            /* -------------------------------------------------------------------------- */
            Padding(
              padding: const EdgeInsets.all(AppPadding.p15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /* -------------------------------------------------------------------------- */
                  /*                                 Client Name                                */
                  /* -------------------------------------------------------------------------- */
                  Text(
                    (reservation.customer?.fullName).orEmpty(),
                    style: context.textTheme.headlineMedium,
                  ),
                  AppSize.s5.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                Phone Number                                */
                  /* -------------------------------------------------------------------------- */
                  Text(
                    "${(reservation.customer?.countryCode).orEmpty()} ${(reservation.customer?.phoneNumber).orEmpty()}",
                    style: context.textTheme.titleMedium,
                  ),
                  AppSize.s5.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                 Total Price                                */
                  /* -------------------------------------------------------------------------- */
                  Text(
                    "${100} ${AppStrings.sar.tr()}",
                    style: context.textTheme.titleMedium,
                  ),
                  /* -------------------------------------------------------------------------- */
                  /*                                    Dates                                   */
                  /* -------------------------------------------------------------------------- */
                  AppSize.s10.height,
                  Row(
                    children: [
                      SvgPicture.asset(
                        SvgAssets.redSparkle,
                        height: AppSize.s40,
                      ),
                      const Spacer(),
                      Text(
                        "${IntlFormatter.timeFormat(reservation.startTime)} - ${IntlFormatter.timeFormat(reservation.endTime)}",
                        style: context.textTheme.titleMedium,
                      )
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class ReservationOrderItemBuilder extends StatelessWidget {
  const ReservationOrderItemBuilder(
      {super.key, required this.reservation, required this.onTap});
  final ReservationOrder reservation;
  final VoidCallback onTap;
  OrderStatus? get status => reservation.status;

  Color get statusColor {
    if (status == OrderStatus.Completed) {
      return ColorManager.blue;
    }
    if (status == OrderStatus.Reviewed) {
      return ColorManager.green;
    }
    if (status == OrderStatus.InQueue || status == OrderStatus.Working) {
      return ColorManager.primary;
    }

    if (status == OrderStatus.Canceled) return ColorManager.red;
    if (status == OrderStatus.Pending) return ColorManager.indigo;

    return ColorManager.orange;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSize.s15),
          color: ColorManager.offWhite,
        ),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: SvgPicture.asset(
                SvgAssets.orderBackgroound,
                fit: BoxFit.cover,
              ),
            ),

            /* -------------------------------------------------------------------------- */
            /*                               Details Builder                              */
            /* -------------------------------------------------------------------------- */
            Padding(
              padding: const EdgeInsets.all(AppPadding.p15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /* -------------------------------------------------------------------------- */
                  /*                                Order Status                                */
                  /* -------------------------------------------------------------------------- */
                  OrderStatusBuilder(status: reservation.status),
                  AppSize.s5.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                 Client Name                                */
                  /* -------------------------------------------------------------------------- */
                  Text(
                    (reservation.customer?.fullName).orEmpty(),
                    style: context.textTheme.headlineMedium,
                  ),
                  AppSize.s5.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                Phone Number                                */
                  /* -------------------------------------------------------------------------- */
                  Text(
                    AppConstants.isArabic
                        ? reservation.serviceArabic
                        : reservation.serviceEnglish,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.labelMedium,
                  ),

                  /* -------------------------------------------------------------------------- */
                  /*                                    Dates                                   */
                  /* -------------------------------------------------------------------------- */
                  AppSize.s10.height,
                  Row(
                    children: [
                      SvgPicture.asset(
                        SvgAssets.redSparkle,
                        height: AppSize.s40,
                      ),
                      const Spacer(),
                      Text(
                        IntlFormatter.timeFormat(
                          reservation.reservation!.startTime.toLocal(),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.labelMedium,
                      )
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class ReservationOrderListTime extends StatelessWidget {
  const ReservationOrderListTime(
      {super.key, required this.reservation, required this.onTap});
  final ReservationOrder reservation;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSize.s15),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppPadding.p5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const ServiceIconSigma(),
            AppSize.s10.width,
            /* ------------------------------- First Part ------------------------------- */
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    (reservation.customer?.fullName).orEmpty(),
                    style: context.textTheme.titleLarge,
                  ),
                  AppSize.s5.height,
                  Text(
                    AppConstants.isArabic
                        ? reservation.serviceArabic
                        : reservation.serviceEnglish,
                    style: context.textTheme.titleSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  AppSize.s5.height,
                  if (reservation.reservation != null)
                    Text(
                      IntlFormatter.dateTimeFormat(
                          reservation.reservation!.startTime.toLocal()),
                      style: context.textTheme.titleSmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
            /* -------------------------------------------------------------------------- */
            /*                               Statuc Builder                               */
            /* -------------------------------------------------------------------------- */
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (reservation.offerId != null ||
                    reservation.sharableOfferId != null) ...[
                  if (reservation.offerId != null)
                    Text(
                      "#${AppStrings.offer.tr()}",
                      style: context.textTheme.titleMedium?.copyWith(
                        color: ColorManager.primary,
                        backgroundColor: ColorManager.lightPrimary,
                      ),
                    ),
                  if (reservation.sharableOfferId != null)
                    Text(
                      "#${AppStrings.sharableOffer.tr()}",
                      style: context.textTheme.titleMedium?.copyWith(
                        color: ColorManager.primary,
                        backgroundColor: ColorManager.lightPrimary,
                      ),
                    ),
                  AppSize.s10.height,
                ],
                OrderStatusBuilder(status: reservation.status),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class PaymentMethodReportListTime extends StatelessWidget {
  const PaymentMethodReportListTime(
      {super.key, required this.paymentGetawayReport, required this.onTap});
  final PaymentGetawayReport paymentGetawayReport;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSize.s15),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppPadding.p5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ServiceIconSigma(
              child: paymentGetawayReport.methodImage! != ''
                  ? CachedNetworkImage(
                      imageUrl: paymentGetawayReport.methodImage!,
                      height: AppSize.s40,
                      width: AppSize.s40,
                    )
                  : null,
            ),
            AppSize.s10.width,
            /* ------------------------------- First Part ------------------------------- */
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    (paymentGetawayReport.methodName).orEmpty(),
                    style: context.textTheme.titleLarge,
                  ),
                  AppSize.s5.height,
                  Text(
                    '${paymentGetawayReport.numberOfTransactions} ${AppStrings.order.tr()}',
                    style: context.textTheme.titleSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  AppSize.s5.height,
                  Text(
                    '${paymentGetawayReport.totalIncome} ${AppStrings.totalIncome.tr()}',
                    style: context.textTheme.titleSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  AppSize.s5.height,
                  Text(
                    '${paymentGetawayReport.totalRefund} ${AppStrings.totalRefund.tr()}',
                    style: context.textTheme.titleSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            /* -------------------------------------------------------------------------- */
            /*                               Statuc Builder                               */
            /* -------------------------------------------------------------------------- */
          ],
        ),
      ),
    );
  }
}

class ExcelHistoryListTime extends StatelessWidget {
  const ExcelHistoryListTime({
    super.key,
    required this.excelHistory,
  });
  final ExcelHistory excelHistory;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => launchUrl(Uri.parse(excelHistory.link)),
      borderRadius: BorderRadius.circular(AppSize.s15),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppPadding.p5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ServiceIconSigma(),
            AppSize.s10.width,
            /* ------------------------------- First Part ------------------------------- */
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    DateFormat('yyyy-MM-dd hh:mm a')
                        .format(DateTime.parse(excelHistory.createdAt)),
                    style: context.textTheme.titleLarge,
                  ),
                  AppSize.s5.height,
                  Text(
                    excelHistory.type,
                    style: context.textTheme.titleSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            /* -------------------------------------------------------------------------- */
            /*                               Statuc Builder                               */
            /* -------------------------------------------------------------------------- */
          ],
        ),
      ),
    );
  }
}

class ServicesReportListTime extends StatelessWidget {
  const ServicesReportListTime(
      {super.key, required this.serviceReport, required this.onTap});
  final ServicesReport serviceReport;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSize.s15),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppPadding.p5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ServiceIconSigma(
              child: serviceReport.imageUrl != ''
                  ? CachedNetworkImage(
                      imageUrl: serviceReport.imageUrl,
                      height: AppSize.s40,
                      width: AppSize.s40,
                    )
                  : null,
            ),
            AppSize.s10.width,
            /* ------------------------------- First Part ------------------------------- */
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    (context.locale == const Locale('ar')
                            ? serviceReport.arabic_Name
                            : serviceReport.english_Name)
                        .orEmpty(),
                    style: context.textTheme.titleLarge,
                  ),
                  AppSize.s5.height,
                  Text(
                    '${serviceReport.reservationCount} ${AppStrings.reservations.tr()}',
                    style: context.textTheme.titleSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            /* -------------------------------------------------------------------------- */
            /*                               Statuc Builder                               */
            /* -------------------------------------------------------------------------- */
          ],
        ),
      ),
    );
  }
}

class AdminReportListItem extends StatelessWidget {
  const AdminReportListItem({super.key, required this.adminReport, this.onTap});

  final AdminReport adminReport;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSize.s15),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppPadding.p5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const ServiceIconSigma(),
            AppSize.s10.width,
            /* ------------------------------- First Part ------------------------------- */
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    (adminReport.userName).orEmpty(),
                    style: context.textTheme.titleLarge,
                  ),
                  AppSize.s5.height,
                  Text(
                    '${adminReport.orderCount} ${AppStrings.order.tr()}',
                    style: context.textTheme.titleSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  AppSize.s5.height,
                  Text(
                    '${adminReport.totalIncome} ${AppStrings.totalIncome.tr()}',
                    style: context.textTheme.titleSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  AppSize.s5.height,
                  Text(
                    '${adminReport.totalRefund} ${AppStrings.totalRefund.tr()}',
                    style: context.textTheme.titleSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            /* -------------------------------------------------------------------------- */
            /*                               Statuc Builder                               */
            /* -------------------------------------------------------------------------- */
          ],
        ),
      ),
    );
  }
}

class ServiceIconSigma extends StatelessWidget {
  const ServiceIconSigma(
      {super.key, this.svg, this.background, this.color, this.child});
  final Widget? child;
  final String? svg;
  final Color? background;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppPadding.p8),
      decoration: BoxDecoration(
        color: background ?? ColorManager.grey1,
        borderRadius: BorderRadius.circular(AppSize.s15),
      ),
      child: child ??
          SvgPicture.asset(
            svg ?? SvgAssets.redSparkle,
            height: AppSize.s40,
            colorFilter: ColorFilter.mode(color ?? ColorManager.grey2, BlendMode.srcIn),
          ),
    );
  }
}

class OrderStatusBuilder extends StatelessWidget {
  const OrderStatusBuilder({super.key, required this.status});
  final OrderStatus? status;

  Color get statusColor {
    if (status == OrderStatus.Completed) {
      return ColorManager.blue;
    }
    if (status == OrderStatus.Reviewed) {
      return ColorManager.green;
    }
    if (status == OrderStatus.InQueue || status == OrderStatus.Working) {
      return ColorManager.primary;
    }

    if (status == OrderStatus.Canceled || status == OrderStatus.Refuneded) {
      return ColorManager.red;
    }
    if (status == OrderStatus.Pending) return ColorManager.indigo;

    return ColorManager.orange;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppPadding.p4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSize.s20),
        color: statusColor,
      ),
      child: Center(
        child: Text(
          (status?.localName).orEmpty(),
          style:
              context.textTheme.labelSmall?.copyWith(color: ColorManager.white),
        ),
      ),
    );
  }
}
