import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';

import '../../../../../domain/models/backend_models.dart';

class CustomOrderActionHistory extends StatelessWidget {
  const CustomOrderActionHistory({
    super.key,
    required this.createdAt,
    required this.action,
    required this.userName,
    required this.branch,
    required this.image,
  });

  final String createdAt;
  final String action;
  final String userName;
  final String image;
  final Branch? branch;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppPadding.p16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppPadding.p16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              blurRadius: 6,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppPadding.p12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              Row(
                children: [
                  // CircleAvatar(
                  //   radius: AppSize.s28,
                  //   backgroundImage: CachedNetworkImageProvider(image),
                  // ),
                  // const SizedBox(width: AppPadding.p12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          userName,
                          style: const TextStyle(
                            fontSize: AppSize.s16,
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: AppPadding.p4),
                        Text(
                          createdAt,
                          style: TextStyle(
                            fontSize: AppSize.s12,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              // Footer Section
              const SizedBox(height: AppPadding.p12),
              // Action Description
              Text(
                AppStrings.action.tr(),
                style: const TextStyle(
                  fontSize: AppSize.s14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppPadding.p4),
              if (branch != null) ...[
                Align(
                  alignment: Alignment.bottomRight,
                  child: Text(
                    "${AppStrings.branchName.tr()} : ${branch!.name}",
                    style: context.textTheme.titleMedium,
                  ),
                ),
                const SizedBox(height: AppPadding.p4),
              ],

              Text(
                action,
                style: const TextStyle(
                  fontSize: AppSize.s14,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: AppPadding.p12),
              Align(
                alignment: Alignment.bottomRight,
                child: Text(
                  createdAt,
                  style: const TextStyle(
                    fontSize: AppSize.s12,
                    color: Colors.grey,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
