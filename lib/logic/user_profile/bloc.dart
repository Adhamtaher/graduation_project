import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graduation_project/logic/user_profile/event.dart';
import 'package:graduation_project/logic/user_profile/state.dart';
import 'package:graduation_project/model/user_model.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileStates> {
  final Dio dio;
  final String token;

  ProfileBloc(this.dio, this.token) : super(ProfileInitial()) {
    on<FetchProfile>((event, emit) async {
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
        final data = response.data['data'][0];
        final user = UserModel.fromJson(data);

        emit(ProfileLoaded(user));
      } catch (e) {
        emit(ProfileError(e.toString()));
      }
    });
  }
}
