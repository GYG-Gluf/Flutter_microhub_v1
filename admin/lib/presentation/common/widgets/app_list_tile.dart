import 'package:cached_network_image/cached_network_image.dart';
import 'package:easybook/app/extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../domain/models/backend_models.dart';
import '../../resources/assets_manager.dart';
import '../../resources/color_manager.dart';
import '../../resources/constants_manager.dart';
import '../../resources/font_manager.dart';
import '../../resources/values_manager.dart';

class AppListTile extends StatelessWidget {
  const AppListTile({
    super.key,
    required this.arTitle,
    required this.enTitle,
    this.subTitle,
    this.leadingSvg,
    this.leadingUrl,
    required this.onEdit,
  });
  final String arTitle;
  final String enTitle;
  final String? subTitle;
  final String? leadingSvg;
  final String? leadingUrl;
  final Function(BuildContext) onEdit;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppPadding.p15),
      child: ListTile(
        /* -------------------------------------------------------------------------- */
        /*                                   Leading                                  */
        /* -------------------------------------------------------------------------- */
        leading: CircleAvatar(
          radius: AppSize.s22,
          backgroundColor: ColorManager.backgroundColor,
          backgroundImage: leadingUrl != null
              ? CachedNetworkImageProvider(leadingUrl!)
              : null,
          child: leadingSvg != null ? SvgPicture.asset(leadingSvg!) : null,
        ),
        /* -------------------------------------------------------------------------- */
        /*                                    title                                   */
        /* -------------------------------------------------------------------------- */
        title: Text.rich(
          TextSpan(
            text: "$enTitle - ",
            children: [
              TextSpan(
                text: arTitle,
                style: context.theme.listTileTheme.titleTextStyle
                    ?.copyWith(fontFamily: FontConstants.cairo),
              )
            ],
          ),
        ),
        /* -------------------------------------------------------------------------- */
        /*                                  Sub-Title                                 */
        /* -------------------------------------------------------------------------- */
        subtitle: subTitle == null ? null : Text(subTitle!),
        /* -------------------------------------------------------------------------- */
        /*                                  Trailing                                  */
        /* -------------------------------------------------------------------------- */
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: AppSize.s50,
              width: AppSize.s1,
              color: ColorManager.lightPrimary,
            ),
            AppSize.s10.width,
            IconButton(
              onPressed: () => onEdit(context),
              icon: SvgPicture.asset(SvgAssets.edit),
            ),
          ],
        ),
      ),
    );
  }
}



/* -------------------------------------------------------------------------- */
/*                             Employee List Tile                             */
/* -------------------------------------------------------------------------- */

class EmployeeListTile extends StatelessWidget {
  const EmployeeListTile({
    super.key,
    required this.employee,
    required this.onTap,
    this.onDelete,
    this.onToggleActive,
  });
  final Employee employee;
  final VoidCallback onTap;
  final VoidCallback? onDelete;
  final ValueChanged<bool>? onToggleActive;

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
      title: Text(name),
      /* ------------------------------- Sub- Title ------------------------------- */
      subtitle: Text(position.orEmpty()),
      /* -------------------------------- Trailing -------------------------------- */
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            SvgAssets.locationPin,
            height: AppSize.s20,
          ),
          AppSize.s5.width,
          Text(
            branch.orEmpty(),
            style: context.textTheme.bodyMedium,
          ),
          if (onToggleActive != null) ...[
            AppSize.s5.width,
            CupertinoSwitch(
              value: employee.isActive ?? true,
              onChanged: onToggleActive,
              activeTrackColor: ColorManager.primary,
            ),
          ],
          if (onDelete != null)
            IconButton(
              onPressed: onDelete,
              icon: const Icon(Icons.delete, color: Colors.red),
            ),
        ],
      ),
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                   Getters                                  */
  /* -------------------------------------------------------------------------- */
  String? get position => AppConstants.isArabic
      ? employee.position?.positionInArabic
      : employee.position?.positionInEnglish;
  String? get branch => employee.branch?.name;
  String get name => AppConstants.isArabic ? employee.arName : employee.enName;
}
