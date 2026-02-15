import '../../model/register_model.dart';

abstract class SignUpEvent{}

class CreateAccount extends SignUpEvent{
  final RegisterModel model;

  CreateAccount(this.model);

}