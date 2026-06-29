import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/domain/usecases/backend/offers/update_offer_active_usecase.dart';
import 'package:easybook/presentation/common/freezed/freezed.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../app/app_enums.dart';
import '../../../domain/models/backend_models.dart';
import '../../../domain/usecases/backend/offers/delete_offer_usecase.dart';
import '../../../domain/usecases/backend/offers/offers_usecase.dart';
import '../../../domain/usecases/backend/reports/offers_report_usecase.dart';
import '../../resources/helpers.dart';
import '../../resources/routes_manager.dart';
import '../../resources/strings_manager.dart';
import 'offers_states.dart';

class OffersCubit extends Cubit<OffersStates> {
  OffersCubit(this._offersUseCase, this._activeUseCase,
      this._deleteOfferUseCase, this._offersReportUseCase)
      : super(OffersInitState());
  static OffersCubit get(context) => BlocProvider.of(context);
  final OffersUseCase _offersUseCase;
  final UpdateOfferActiveUseCase _activeUseCase;
  final DeleteOfferUseCase _deleteOfferUseCase;
  final OffersReportUseCase _offersReportUseCase;

  /* -------------------------------------------------------------------------- */
  /*                             Get Employee Types                             */
  /* -------------------------------------------------------------------------- */
  bool isLoading = false;
  List<Offer> availableOffers = [];
  PaginationObject _paginationObject = PaginationObject(
    10,
    0,
    false,
    Constants.empty,
    SortType.DESC,
    null,
    null,
    null,
    null,
  );

  refresh() {
    availableOffers.clear();
    _paginationObject = _paginationObject.copyWith(
      reachedMaxPages: false,
      currentPage: 0,
    );
    getOffers();
  }

  getOffers() async {
    if (_paginationObject.reachedMaxPages) return;

    debugPrint('Pagination Object: $_paginationObject');

    _paginationObject = _paginationObject.copyWith(
        currentPage: _paginationObject.currentPage + 1);
    isLoading = true;
    emit(OffersLoadingState());

    final input = OffersUseCaseInputs(
      page: _paginationObject.currentPage,
      limit: _paginationObject.limit,
      sortBy: _paginationObject.sortBy,
      order: _paginationObject.order,
    );

    (await _offersUseCase.execute(input)).fold(
      (failure) {
        isLoading = false;
        emit(OffersErrorState());
      },
      (result) {
        if (result.items.length < _paginationObject.limit) {
          _paginationObject = _paginationObject.copyWith(reachedMaxPages: true);
        }

        isLoading = false;
        availableOffers.addAll(result.items);
        emit(OffersSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                 Get Report                                 */
  /* -------------------------------------------------------------------------- */
  bool loadingRepoort = false;
  double totalUsages = 0;
  double totalRevenue = 0;
  List<OfferReport> offersReport = [];
  getReport() {
    loadingRepoort = true;
    emit(GetReportLoadingState());
    _offersReportUseCase.execute(null).then(
          (usecase) => usecase.fold(
            (failure) {
              loadingRepoort = false;
              emit(GetReportErrorState());
            },
            (report) {
              loadingRepoort = false;
              offersReport.clear();
              offersReport.addAll(report);
              for (var item in offersReport) {
                totalUsages += item.usageCount;
                totalRevenue += double.tryParse(item.totalRevenue).orZero();
              }
              emit(GetReportSuccessState());
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                                Switch Active                               */
  /* -------------------------------------------------------------------------- */
  switchOfferActive(Offer offer) async {
    offer.isActive = !offer.isActive;
    emit(SwitchActiveState());
    (await _activeUseCase.execute(
      UpdateOfferActiveUseCaseInputs(
        id: offer.id,
        active: offer.isActive,
      ),
    ))
        .fold(
      (failure) {
        offer.isActive = !offer.isActive;
        emit(SwitchActiveState());
        PopupsManager.showExceptionDialog(failure.message);
      },
      (_) {},
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                Delete Offer                                */
  /* -------------------------------------------------------------------------- */
  Future<void> deleteOffer(BuildContext context, Offer offer) async {
    DialogsHelper.showActionConfirm(
      context,
      message: AppStrings.remove.tr(),
      onConfirm: () async {
        PopupsManager.showLoadingDialog();
        (await _deleteOfferUseCase.execute(offer.id)).fold(
          (failure) {
            PopupsManager.showExceptionDialog(failure.message);
          },
          (_) {
            context.pop();
            PopupsManager.dismiss();
            availableOffers.removeWhere((item) => item.id == offer.id);
            emit(RemoveOfferState());
            getReport();
          },
        );
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                On Add Offer                                */
  /* -------------------------------------------------------------------------- */
  onAddOffer(Offer offer) {
    refresh();
    getReport();
  }

  /* -------------------------------------------------------------------------- */
  /*                             Open Offer Details                             */
  /* -------------------------------------------------------------------------- */
  openOfferDetails(BuildContext context, Offer offer) async {
    context.push(
      Routes.offerDetails,
      extra: [
        offer,
        onEditOffer,
        switchOfferActive,
        deleteOffer,
      ],
    ).then((_) {
      refresh();
      getReport();
    });
  }

  /* -------------------------------------------------------------------------- */
  /*                                   On Edit                                  */
  /* -------------------------------------------------------------------------- */
  onEditOffer(Offer offer) {
    final currentOffer =
        availableOffers.firstWhere((item) => item.id == offer.id);
    currentOffer.arName = offer.arName;
    currentOffer.enName = offer.enName;
    currentOffer.services = offer.services;
    currentOffer.branches = offer.branches;
    currentOffer.percentage = offer.percentage;
    currentOffer.startDateTime = offer.startDateTime;
    currentOffer.endDateTime = offer.endDateTime;
    emit(EditOfferState());
    getReport();
  }
}
