import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graduation_project/logic/logout/event.dart';
import 'package:graduation_project/logic/logout/state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LogoutBloc extends Bloc<LogoutEvent, LogoutStates> {
  final Dio dio;

  LogoutBloc(this.dio) : super(LogoutInitial()) {
    on<LogoutSubmitted>((event, emit) async {
      emit(LogoutLoading());

      try {
        final prefs = await SharedPreferences.getInstance();
        final token = prefs.getString('token');

        if (token != null) {
          await dio.post(
            'https://vcare.integration25.com/api/auth/logout',
            options: Options(
              headers: {
                'Authorization': 'Bearer $token',
                'Accept': 'application/json',
              },
            ),
          );
        }
        await prefs.clear();

        emit(LogoutLoaded());
      } catch (e) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.clear();
        emit(LogoutError(e.toString()));
      }
    });
  }
}
