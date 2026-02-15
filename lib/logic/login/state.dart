abstract class LoginStates{}

class LoginInitial extends LoginStates{}
class LoginLoading extends LoginStates{}
class LoginLoaded extends LoginStates{
  final String token;
  final String username;

  LoginLoaded({required this.token, required this.username});
}
class LoginError extends LoginStates{
  final String message;

  LoginError(this.message);

}