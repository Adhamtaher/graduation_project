abstract class LogoutStates{}

class LogoutInitial extends LogoutStates{}
class LogoutLoading extends LogoutStates{}
class LogoutLoaded extends LogoutStates{}
class LogoutError extends LogoutStates{
  final String message;

  LogoutError(this.message);
}