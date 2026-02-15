import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graduation_project/logic/speciality/state.dart';

import '../../model/speciality_model.dart';
import 'event.dart';

class SpecialityBloc extends Bloc<SpecialityEvent, SpecialityState> {
  final Dio dio;
  final String token;

  SpecialityBloc(this.dio, this.token) : super(SpecialityInitial()) {
    on<GetSpecialities>((event, emit) async {
      emit(SpecialityLoading());
      try {
        final response = await dio.get(
          'https://vcare.integration25.com/api/specialization/index',
          options: Options(
            headers: {
              'Accept': 'application/json',
              'Authorization': 'Bearer $token',
            },
          ),
        );

        final List data = response.data['data'];
        final list = data.map((e) => Speciality.fromJson(e)).toList();

        emit(SpecialityLoaded(list));
      } catch (e) {
        emit(SpecialityError(e.toString()));
      }
    });
  }
}
