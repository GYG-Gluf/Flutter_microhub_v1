import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/models/backend_models.dart';

import 'reservation_details_states.dart';

class ReservationDetailsCubit extends Cubit<ReservationDetailsStates> {
  ReservationDetailsCubit(this.reservation)
      : super(ReservationDetailsInitState());
  static ReservationDetailsCubit get(context) => BlocProvider.of(context);
  final Reservation reservation;
  
}
