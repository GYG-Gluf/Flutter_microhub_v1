import 'package:easybook/app/extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../resources/values_manager.dart';

class ReservationHeader extends StatelessWidget {
  const ReservationHeader({
    super.key,
    required this.title,
    required this.subTitle,
    this.onBack,
  });
  final String title;
  final String subTitle;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (onBack != null) ...[
          BackButton(onPressed: onBack),
          AppSize.s10.width,
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  title,
                  style: context.textTheme.headlineMedium,
                ),
              ),
              AppSize.s20.height,
              Text(
                subTitle,
                style: context.textTheme.labelMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
