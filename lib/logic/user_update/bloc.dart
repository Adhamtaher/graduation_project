import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graduation_project/logic/user_update/event.dart';
import 'package:graduation_project/logic/user_update/state.dart';
import 'package:graduation_project/model/user_model.dart';

class UserUpdateBloc extends Bloc<UserUpdateEvent, UserUpdateStates> {
  final Dio dio;
  final String token;

  UserUpdateBloc(this.dio, this.token) : super(UserUpdateInitial()) {
    on<FetchUserProfile>((event, emit) async {
      emit(UserUpdateLoading());

      try {
        final response = await dio.get(
          'https://vcare.integration25.com/api/user/profile',
          options: Options(
            headers: {
              'Authorization': 'Bearer $token',
              'Accept': 'application/json',
            },
          ),
        );
        final userJson = response.data['data'][0];
        final user = UserModel.fromJson(userJson);

        emit(UserUpdateLoaded(user));
      } catch (e) {
        emit(UserUpdateError(e.toString()));
      }
    });
    on<UserUpdateSubmitted>((event, emit) async {
      emit(UserUpdateLoading());

      try {
        await dio.post(
          'https://vcare.integration25.com/api/user/update',
          data: FormData.fromMap(event.model.toJson()),
          options: Options(
            headers: {
              'Authorization': 'Bearer $token',
              'Accept': 'application/json',
            },
          ),
        );

        emit(UserUpdateSuccess());
      } catch (e) {
        emit(UserUpdateError(e.toString()));
      }
    });
  }
}
