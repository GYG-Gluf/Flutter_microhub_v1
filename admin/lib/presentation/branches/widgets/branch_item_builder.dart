import 'package:cached_network_image/cached_network_image.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../domain/models/backend_models.dart';

class BranchItemBuilder extends StatelessWidget {
  const BranchItemBuilder({
    super.key,
    required this.branch,
    required this.onTap,
    this.onEdit,
    this.onDelete,
    this.onToggleActive,
  });
  
  final Branch branch;
  final Function(Branch) onTap;
  final Function(Branch)? onEdit;
  final Function(Branch)? onDelete;
  final Function(Branch, bool)? onToggleActive;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: context.theme.elevatedButtonTheme.style?.copyWith(
        backgroundColor: const WidgetStatePropertyAll(ColorManager.offWhite),
        padding: const WidgetStatePropertyAll(EdgeInsets.zero),
      ),
      onPressed: () => onTap(branch),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: SvgPicture.string(
              """
              <svg width="105" height="138" viewBox="0 0 105 138" fill="none" xmlns="http://www.w3.org/2000/svg">
                <path d="M127.915 138.502c-31.936 0-57.917-25.982-57.917-57.917 0-26.503 17.885-49.543 43.484-56.053 6.105-1.552 12.498 2.168 14.074 8.376 1.586 6.209-2.178 12.511-8.375 14.086-15.314 3.892-26.016 17.71-26.016 33.602 0 19.159 15.591 34.75 34.75 34.75 15.88 0 29.699-10.704 33.603-26.028 1.575-6.209 7.888-9.96 14.085-8.374 6.197 1.575 9.939 7.889 8.363 14.086-6.521 25.599-29.56 43.472-56.051 43.472z" fill="#25314C" fill-opacity=".05"/>
                <path opacity=".4" d="M127.914 184.836c-57.488 0-104.25-46.774-104.25-104.25 0-57.477 46.762-104.25 104.25-104.25 2.514 0 5.039.138 7.53.416 6.359.706 10.934 6.44 10.239 12.788-.718 6.359-6.51 11.016-12.788 10.228a45.003 45.003 0 0 0-4.981-.265c-44.7 0-81.083 36.371-81.083 81.083 0 44.712 36.383 81.083 81.083 81.083 44.7 0 81.083-36.371 81.083-81.083 0-1.656-.092-3.301-.266-4.946-.718-6.36 3.834-12.092 10.193-12.822 6.556-.788 12.105 3.844 12.812 10.192.289 2.525.428 5.051.428 7.565 0 57.488-46.762 104.261-104.25 104.261z" fill="#25314C" fill-opacity=".05"/>
              </svg>
              """,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppPadding.p10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // تم حل مشكلة الكراش لو مسار الصورة راجع مضروب من السيرفر
                ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: branch.image,
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                    errorWidget: (context, url, error) => const CircleAvatar(
                      radius: 25,
                      child: Icon(Icons.store, size: 20),
                    ),
                  ),
                ),
                AppSize.s10.height,
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        branch.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.titleLarge,
                      ),
                    ),
                    /* --------------------------- Active / InActive Switch -------------------------- */
                    if (onToggleActive != null)
                      Transform.scale(
                        scale: 0.7,
                        child: CupertinoSwitch(
                          value: branch.isActive ?? true,
                          activeTrackColor: ColorManager.primary,
                          onChanged: (val) => onToggleActive?.call(branch, val),
                        ),
                      ),
                    /* ------------------------------- Edit Button ------------------------------ */
                    if (onEdit != null)
                      IconButton(
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        onPressed: () => onEdit?.call(branch),
                        icon: const Icon(Icons.edit, size: 20),
                      ),
                    const SizedBox(width: 8),
                    /* ------------------------------ Delete Button ----------------------------- */
                    if (onDelete != null)
                      IconButton(
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        onPressed: () => onDelete?.call(branch),
                        icon: const Icon(Icons.delete, color: Colors.red, size: 20),
                      ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}