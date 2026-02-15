import 'package:graduation_project/model/register_model.dart';
import 'package:graduation_project/model/user_model.dart';

abstract class UserUpdateEvent{}

class FetchUserProfile extends UserUpdateEvent{}

class UserUpdateSubmitted extends UserUpdateEvent{
  final UserModel model;

  UserUpdateSubmitted(this.model);
}