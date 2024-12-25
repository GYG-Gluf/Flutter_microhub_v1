import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';
import 'orders_report_usecase.dart';

class ArtistReportUseCase
    extends BaseUseCase<OrdersReportUseCaseInputs, Report> {
  final BackendRepository _repository;

  ArtistReportUseCase(this._repository);
  @override
  Future<Either<Failure, Report>> execute(
          OrdersReportUseCaseInputs input) async =>
      _repository.getArtistReport(input.request);
}
