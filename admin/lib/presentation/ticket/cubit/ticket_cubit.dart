import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/models/backend_models.dart';
import '../../resources/pdf_generator.dart';
import 'ticket_states.dart';

class TicketCubit extends Cubit<TicketStates> {
  TicketCubit(this.receipt) : super(TicketInitState());
  static TicketCubit get(context) => BlocProvider.of(context);
  final OrderReceipt receipt;

  double get discount => receipt.discount <= 0
      ? 0
      : ((receipt.services.fold(0.0, (sum, service) => sum + service.price) -
              receipt.totalPayment))
          .roundToDouble();

  double get totalPaymentValue => isRefund ? totalRefund : receipt.totalPayment;
  double get totalRefund => receipt.totalPayment * -1;

  bool get isRefund => receipt.totalPayment < 0;

  bool showLottie = true;
  hideLottie() {
    showLottie = false;
    emit(HideLottieState());
  }

  List<String> getMessage() {
    if (receipt.message.contains("\n")) {
      final result = receipt.message.split("\n");
      if (result.length == 3) {
        return result;
      }
    }
    return [receipt.message];
  }

  /* -------------------------------------------------------------------------- */
  /*                                Share as PDF                                */
  /* -------------------------------------------------------------------------- */
  sharePdf() {
    AppPdfGenerator.shareReceipt(receipt);
  }

  downloadPdf() {
    AppPdfGenerator.openReceipt(receipt);
  }
}
