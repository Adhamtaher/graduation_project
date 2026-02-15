abstract class SignUpStates{}

class SignUpInitial extends SignUpStates{}
class SignUpLoading extends SignUpStates{}
class SignUpLoaded extends SignUpStates{
  final String token;
  final String username;

  SignUpLoaded({required this.token, required this.username});
}
class SignUpError extends SignUpStates{
  final String message;

  SignUpError(this.message);

}