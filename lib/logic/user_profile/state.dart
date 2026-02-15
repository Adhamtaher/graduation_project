import 'package:graduation_project/model/user_model.dart';

abstract class ProfileStates{}

class ProfileInitial extends ProfileStates{}
class ProfileLoading extends ProfileStates{}
class ProfileLoaded extends ProfileStates{
  final UserModel user;

  ProfileLoaded(this.user);
}
class ProfileError extends ProfileStates{
  final String message;

  ProfileError(this.message);
}