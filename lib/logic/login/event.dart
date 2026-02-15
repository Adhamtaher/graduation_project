import 'package:graduation_project/model/register_model.dart';

abstract class LoginEvent{}

class LoginSubmitted extends LoginEvent{
  final RegisterModel model;

  LoginSubmitted(this.model);
}