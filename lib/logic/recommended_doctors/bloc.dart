import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graduation_project/logic/recommended_doctors/event.dart';
import 'package:graduation_project/logic/recommended_doctors/state.dart';
import 'package:graduation_project/model/doctor.dart';

class DoctorsBloc extends Bloc<DoctorsEvent, DoctorsStates> {
  final Dio dio;
  final String token;

  DoctorsBloc(this.dio, this.token) : super(DoctorsInitial()) {
    on<GetDoctors>((event, emit) async {
      emit(DoctorsLoading());
      try {
        final response = await dio.get(
          'https://vcare.integration25.com/api/doctor/index',
          options: Options(
            headers: {
              'Accept': 'application/json',
              'Authorization': 'Bearer $token',
            },
          ),
        );
        final List list = response.data['data'];
        final doctors = list.map((e) => Doctor.fromJson(e)).toList();

        emit(DoctorsLoaded(doctors));
      } catch (e) {
        emit(DoctorsError(e.toString()));
      }
    });

    on<SearchDoctors>((event, emit) async {
      emit(DoctorsLoading());
      try {
        final response = await dio.get(
          'https://vcare.integration25.com/api/doctor/doctor-search',
          queryParameters: {'name': event.name},
          options: Options(
            headers: {
              'Accept': 'application/json',
              'Authorization': 'Bearer $token',
            },
          ),
        );
        final List list = response.data['data'];
        final doctors = list.map((e) => Doctor.fromJson(e)).toList();

        emit(DoctorsLoaded(doctors));
      } catch (e) {
        emit(DoctorsError(e.toString()));
      }
    });

    on<FilterDoctors>((event, emit) async {
      emit(DoctorsLoading());
      try {
        final response = await dio.get(
          'https://vcare.integration25.com/api/doctor/doctor-filter',
          queryParameters: {'specialization': event.specialization},
          options: Options(
            headers: {
              'Accept': 'application/json',
              'Authorization': 'Bearer $token',
            },
          ),
        );
        final List list = response.data['data'];
        final doctors = list.map((e) => Doctor.fromJson(e)).toList();

        emit(DoctorsLoaded(doctors));
      } catch (e) {
        emit(DoctorsError(e.toString()));
      }
    });
  }
}
