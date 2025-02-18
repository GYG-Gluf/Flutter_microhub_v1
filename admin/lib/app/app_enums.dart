// ignore_for_file: constant_identifier_names

import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';

enum UserRole {
  ADMIN,
  SUPERADMIN,
  // BRANCHMANAGER,
  COORDINATOR,
  RECEPTIONIST,
  ACCOUNTANT,
  ARTIST,
  ARTISTMANAGER,
  // TABLEMANAGER,
}

// export enum Postion {
//   ADMIN = "ADMIN",
//   SUPERADMIN = "SUPERADMIN",
//   BRANCHMANAGER = "BRANCHMANAGER",
//   COORDINATOR = "COORDINATOR",
//   RECEPTIONIST = "RECEPTIONIST",
//   ACCOUNTANT = "ACCOUNTANT",
//   ARTIST = "ARTIST",
//   ARTISTMANAGER = "ARTISTMANAGER",
//   TABLEMANAGER = "TABLEMANAGER",
// }


enum SortType {
  ASC,
  DESC,
}

enum OrderStatus {
  Pending,
  InQueue,
  Working,
  Completed,
  Reviewed,
  Canceled,
  Abscent,
  Refuneded,
}

enum OrderPaymentStatus {
  Paid,
  PartiallyPaid,
}

enum FilterPeriod {
  daily,
  weekly,
  monthly,
}

extension OrderHelper on OrderStatus {
  String get localName => switch (this) {
        OrderStatus.Pending => AppStrings.pending.tr(),
        OrderStatus.InQueue => AppStrings.inQueue.tr(),
        OrderStatus.Working => AppStrings.working.tr(),
        OrderStatus.Reviewed => AppStrings.reviewed.tr(),
        OrderStatus.Completed => AppStrings.completed.tr(),
        OrderStatus.Canceled => AppStrings.canceled.tr(),
        OrderStatus.Abscent => AppStrings.abscent.tr(),
        OrderStatus.Refuneded => AppStrings.refunded.tr(),
      };

  String get serverName => name;
}

extension PaymentStatusHelper on OrderPaymentStatus {
  String get localName => switch (this) {
        OrderPaymentStatus.Paid => AppStrings.paid.tr(),
        OrderPaymentStatus.PartiallyPaid => AppStrings.partiallyPaid.tr(),
      };

  String get serverName => switch (this) {
        OrderPaymentStatus.Paid => "paid",
        OrderPaymentStatus.PartiallyPaid => "partially paid",
      };
}

extension FilterPeriodHelper on FilterPeriod {
  String get localName => switch (this) {
        FilterPeriod.daily => AppStrings.daily.tr(),
        FilterPeriod.weekly => AppStrings.weekly.tr(),
        FilterPeriod.monthly => AppStrings.monthly.tr(),
      };
}
