import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graduation_project/logic/book_appointment/state.dart';

import 'event.dart';

class AppointmentBloc extends Bloc<AppointmentEvent, AppointmentState> {
  final Dio dio;
  final String token;

  AppointmentBloc(this.dio, this.token) : super(AppointmentInitial()) {
    on<BookAppointmentSubmitted>((event, emit) async {
      emit(AppointmentLoading());

      try {
        await dio.post(
          'https://vcare.integration25.com/api/appointment/store',
          data: FormData.fromMap(event.request.toJson()),
          options: Options(
            headers: {
              "Authorization": "Bearer $token",
              "Accept": "application/json",
            },
          ),
        );

          emit(AppointmentLoaded(event.request));
      } catch (e) {
          emit(AppointmentError(e.toString()));
      }
    });
  }
}
