import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graduation_project/logic/home/state.dart';
import '../../model/doctor.dart';
import 'event.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final Dio dio;
  final String token;

  HomeBloc(this.dio, this.token) : super(HomeInitial()) {
    on<FetchDoctors>((event, emit) async {
      emit(HomeLoading());

      try {
        final response = await dio.get(
          'https://vcare.integration25.com/api/home/index',
          options: Options(
            headers: {
              'Accept': 'application/json',
              'Authorization': 'Bearer $token',
            },
          ),
        );

        final List data = response.data['data'];
        final List<Doctor> doctors = [];

        for (final specialization in data) {
          for (final doctorJson in specialization['doctors']) {
            doctors.add(Doctor.fromJson(doctorJson));
          }
        }

        emit(HomeLoaded(doctors));
      } catch (e) {
        emit(HomeError(e.toString()));
      }
    });
  }
}
