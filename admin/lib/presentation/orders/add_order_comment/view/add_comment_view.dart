import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/app_button.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../data/local/file_picker.dart';
import '../../../../domain/models/backend_models.dart';
import '../../../common/widgets/circular_image_picker.dart';
import '../../../resources/assets_manager.dart';
import '../cubit/add_comment_cubit.dart';
import '../cubit/add_comment_states.dart';

class OrderCommentView extends StatelessWidget {
  const OrderCommentView({
    super.key,
    required this.order,
    required this.onOrderComment,
  });
  final String order;
  final Function(OrderComment) onOrderComment;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OrderCommentCubit(order, onOrderComment, instance()),
      child: const _OrderCommentViewBuilder(),
    );
  }
}

class _OrderCommentViewBuilder extends StatelessWidget {
  const _OrderCommentViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrderCommentCubit, OrderCommentStates>(
      builder: (context, state) {
        final cubit = OrderCommentCubit.get(context);

        return Form(
          key: cubit.formKey,
          child: Scaffold(
            body: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                horizontal: AppPadding.p20,
                vertical: AppPadding.p40,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /* -------------------------------------------------------------------------- */
                  /*                                  App Bar                                   */
                  /* -------------------------------------------------------------------------- */
                  AppBar(title: Text(AppStrings.addCommnet.tr())),
                  AppSize.s50.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                 Icon Picker                                */
                  /* -------------------------------------------------------------------------- */
                  _CommentImagePicker(
                    title: AppStrings.imageBefore.tr(),
                    image: cubit.before,
                    onPick: cubit.onAddBefore,
                  ),
                  AppSize.s20.height,
                  _CommentImagePicker(
                    title: AppStrings.imageAfter.tr(),
                    image: cubit.after,
                    onPick: cubit.onAddAfter,
                  ),
                  AppSize.s40.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                 Arabic Name                                */
                  /* -------------------------------------------------------------------------- */
                  TextFormField(
                    textInputAction: TextInputAction.next,
                    controller: cubit.notesController,
                    validator: cubit.fieldsValidator,
                    maxLines: 4,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.all(AppPadding.p10),
                      filled: true,
                      fillColor: ColorManager.offWhite,
                      hintText: AppStrings.notes.tr(),
                    ),
                  ),
                  AppSize.s20.height,
                  AppSize.s50.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                   Button                                   */
                  /* -------------------------------------------------------------------------- */
                  AppButton(
                    text: AppStrings.addCommnet.tr(),
                    onPressed: cubit.after == null || cubit.before == null
                        ? null
                        : () => cubit.addCommnet(context),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _CommentImagePicker extends StatelessWidget {
  const _CommentImagePicker(
      {super.key,
      this.image,
      required this.onPick,
      this.url,
      required this.title});
  final String title;
  final String? url;
  final File? image;
  final Function(File) onPick;
  AppFilePicker get _filePicker => instance<AppFilePicker>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _onPickImage,
      child: Row(
        children: [
          /* ------------------------------ Icon Builder ------------------------------ */
          Container(
            padding:
                EdgeInsets.all(imageExist ? AppPadding.p40 : AppPadding.p30),
            decoration: BoxDecoration(
              color: ColorManager.offWhite,
              borderRadius: BorderRadius.circular(AppSize.s15),
              image: image == null && url == null
                  ? null
                  : DecorationImage(
                      fit: BoxFit.cover,
                      image: url != null
                          ? CachedNetworkImageProvider(url!)
                          : FileImage(image!),
                    ),
            ),
            child: imageExist ? null : SvgPicture.asset(SvgAssets.upload),
          ),
          AppSize.s10.width,
          /* --------------------------------- Message -------------------------------- */
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: context.textTheme.titleLarge,
                ),
                AppSize.s10.height,
                Text(
                  AppStrings.uploadImage.tr(),
                  style: context.textTheme.labelMedium,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  bool get imageExist => image != null || url != null;
  _onPickImage() {
    _filePicker.pickSingleImage().then(
      (image) {
        if (image == null) return;
        onPick.call(image);
      },
    );
  }
}
