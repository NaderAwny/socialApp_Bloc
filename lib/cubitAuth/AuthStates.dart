abstract class Authstates {}

class AuthIntialState extends Authstates {}

class AuthLoadingState extends Authstates {}

class AuthSuccessState extends Authstates {}

class AuthErrorState extends Authstates {
  String message;
  AuthErrorState({required this.message});
}