import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graduation_project/logic/sign_up/event.dart';
import 'package:graduation_project/logic/sign_up/state.dart';
import 'package:graduation_project/model/register_model.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpStates> {
  final Dio dio;

  SignUpBloc(this.dio) : super(SignUpInitial()) {
    on<CreateAccount>((event, emit) async {
      emit(SignUpLoading());
      try {
        final response = await dio.post(
          'https://vcare.integration25.com/api/auth/register',
          data: FormData.fromMap(event.model.toJson()),
          options: Options(headers: {'Accept': 'application/json'}),
        );
        if (response.statusCode == 200) {
          final result = RegisterModel.fromJson(response.data);
          emit(SignUpLoaded(token: result.token!, username: result.username!));
        } else {
          emit(SignUpError('Failed  to create an account'));
        }
      } on DioException catch (e) {
        final data = e.response?.data?['data'];
        if (e.response?.statusCode == 422 &&
            data != null &&
            data['email'] != null) {
          emit(SignUpError(data['email'][0]));
        } else {
          emit(
            SignUpError(
              e.response?.data?['Validation error'] ?? 'Something went wrong',
            ),
          );
        }
      } catch (e) {
        emit(SignUpError(e.toString()));
      }
    });
  }
}
