import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/font_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AuthTitleHeader extends StatelessWidget {
  const AuthTitleHeader(
      {super.key, required this.title, required this.subTitle});
  final String title;
  final String subTitle;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Expanded(
          child: FittedBox(
            child: Text(
              title,
              style: context.textTheme.displayMedium
                  ?.copyWith(fontWeight: FontWeightManager.bold),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        AppSize.s18.height,
        Expanded(
          child: Text(
            subTitle,
            style: context.textTheme.labelMedium,
          ),
        ),
      ],
    );
  }
}
