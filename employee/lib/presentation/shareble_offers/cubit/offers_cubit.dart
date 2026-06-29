import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/domain/usecases/backend/offers/update_offer_active_usecase.dart'; // ignore: unused_import
import 'package:easybook/presentation/common/freezed/freezed.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../app/app_enums.dart';
import '../../../domain/models/backend_models.dart';
import '../../../domain/usecases/backend/offers/delete_offer_usecase.dart'; // ignore: unused_import
import '../../../domain/usecases/backend/offers/offers_usecase.dart'; // ignore: unused_import
import '../../../domain/usecases/backend/reports/sharable_offers_report_usecase.dart';
import '../../../domain/usecases/backend/sharable_offers/delete_offer_usecase.dart';
import '../../../domain/usecases/backend/sharable_offers/offers_usecase.dart';
import '../../../domain/usecases/backend/sharable_offers/update_offer_active_usecase.dart';
import '../../resources/helpers.dart';
import '../../resources/routes_manager.dart';
import '../../resources/strings_manager.dart';
import 'offers_states.dart';

class SharableOffersCubit extends Cubit<SharableOffersStates> {
  SharableOffersCubit(this._offersUseCase, this._activeUseCase,
      this._deleteSharableOfferUseCase, this._offersReportUseCase)
      : super(OffersInitState());
  static SharableOffersCubit get(context) => BlocProvider.of(context);
  final SharableOffersUseCase _offersUseCase;
  final UpdateSharableOfferActiveUseCase _activeUseCase;
  final DeleteSharableOfferUseCase _deleteSharableOfferUseCase;
final SharableOffersReportUseCase _offersReportUseCase;
  /* -------------------------------------------------------------------------- */
  /*                             Get Employee Types                             */
  /* -------------------------------------------------------------------------- */
  bool isLoading = false;
  List<Offer> availableOffers = [];
  final PaginationObject _paginationObject = PaginationObject(
    10,
    1,
    false,
    Constants.empty,
    SortType.DESC,
    null,
    null,
    null,
    null,
  );
  getSharableOffers() async {
    // if (_paginationObject.reachedMaxPages) return;
    availableOffers.clear();
    isLoading = true;
    emit(OffersLoadingState());
    final input = SharableOffersUseCaseInputs(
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
        availableOffers.addAll(result);
        isLoading = false;
        emit(OffersSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                Switch Active                               */
  /* -------------------------------------------------------------------------- */
  switchSharableOfferActive(Offer offer) async {
    offer.isActive = !offer.isActive;
    emit(SwitchActiveState());
    (await _activeUseCase.execute(
      UpdateSharableOfferActiveUseCaseInputs(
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
  /*                                Delete SharableOffer                                */
  /* -------------------------------------------------------------------------- */
  Future<void> deleteSharableOffer(BuildContext context, Offer offer) async {
    DialogsHelper.showActionConfirm(
      context,
      message: AppStrings.remove.tr(),
      onConfirm: () async {
        PopupsManager.showLoadingDialog();
        (await _deleteSharableOfferUseCase.execute(offer.id)).fold(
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
  /*                                On Add SharableOffer                                */
  /* -------------------------------------------------------------------------- */
  onAddSharableOffer(Offer offer) {
    getSharableOffers();
    getReport();
  }

  /* -------------------------------------------------------------------------- */
  /*                             Open SharableOffer Details                             */
  /* -------------------------------------------------------------------------- */
  openSharableOfferDetails(BuildContext context, Offer offer) async {
    context.push(
      Routes.offerDetails,
      extra: [
        offer,
        onEditSharableOffer,
        switchSharableOfferActive,
        deleteSharableOffer,
      ],
    ).then((_) {
      getSharableOffers();
      getReport();
    });
  }

  /* -------------------------------------------------------------------------- */
  /*                                   On Edit                                  */
  /* -------------------------------------------------------------------------- */
  onEditSharableOffer(Offer offer) {
    final currentSharableOffer =
        availableOffers.firstWhere((item) => item.id == offer.id);
    currentSharableOffer.arName = offer.arName;
    currentSharableOffer.enName = offer.enName;
    currentSharableOffer.services = offer.services;
    currentSharableOffer.branches = offer.branches;
    currentSharableOffer.percentage = offer.percentage;
    currentSharableOffer.startDateTime = offer.startDateTime;
    currentSharableOffer.endDateTime = offer.endDateTime;
    emit(EditSharableOfferState());
    getReport();
  }


   /* -------------------------------------------------------------------------- */
  /*                                 Get Report                                 */
  /* -------------------------------------------------------------------------- */
  bool loadingRepoort = false;
  double totalUsages = 0;
  double totalRevenue = 0;
  List<SharableOfferReport> offersReport = [];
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

}
