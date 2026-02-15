import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graduation_project/logic/doctor_details/event.dart';
import 'package:graduation_project/logic/doctor_details/state.dart';

import '../../model/doctor.dart';

class DoctorDetailsBloc extends Bloc<DoctorDetailsEvent, DoctorDetailsStates> {
  final Dio dio;
  final String token;

  DoctorDetailsBloc(this.dio, this.token) : super(DoctorDetailsInitial()) {
    on<GetDoctorDetails>((event, emit) async {
      emit(DoctorDetailsLoading());

      try {
        final response = await dio.get(
          'https://vcare.integration25.com/api/doctor/show/${event.doctorId}',
          options: Options(
            headers: {
              'Accept': 'application/json',
              'Authorization': 'Bearer $token',
            },
          ),
        );
        final doctor = Doctor.fromJson(response.data['data']);
        emit(DoctorDetailsLoaded(doctor));
      } catch (e) {
        emit(DoctorDetailsError(e.toString()));
      }
    });
  }
}
