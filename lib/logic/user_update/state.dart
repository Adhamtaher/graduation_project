import 'package:graduation_project/model/user_model.dart';

abstract class UserUpdateStates {}

class UserUpdateInitial extends UserUpdateStates{}

class UserUpdateLoading extends UserUpdateStates{}


class UserUpdateLoaded extends UserUpdateStates{
  final UserModel user;

  UserUpdateLoaded(this.user);
}

class UserUpdateSuccess extends UserUpdateStates{}

class UserUpdateError extends UserUpdateStates{
  final String message;

  UserUpdateError(this.message);
}
