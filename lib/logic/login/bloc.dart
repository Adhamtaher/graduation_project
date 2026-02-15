import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graduation_project/logic/login/event.dart';
import 'package:graduation_project/logic/login/state.dart';
import 'package:graduation_project/model/register_model.dart';

class LoginBloc extends Bloc<LoginEvent, LoginStates> {
  final Dio dio;

  LoginBloc(this.dio) : super(LoginInitial()) {
    on<LoginSubmitted>((event, emit) async {
      emit(LoginLoading());
      try {
        final response = await dio.post(
          'https://vcare.integration25.com/api/auth/login',
          data: FormData.fromMap({
            'email': event.model.email,
            'password': event.model.password,
          }),
          options: Options(
            headers: {'Accept': 'application/json'},
          ),
        );
        if (response.statusCode == 200) {
          final result = RegisterModel.fromJson(response.data);
          emit(LoginLoaded(token: result.token!, username: result.username!));
        } else {
          emit(LoginError('Failed  to create an account'));
        }
      } on DioException catch (e) {
        emit(
          LoginError(
            e.response?.data['message'] ?? 'Login failed',
          ),
        );
      } catch (_) {
        emit(
          LoginError('Unexpected error'),
        );
      }
    });
  }
}
