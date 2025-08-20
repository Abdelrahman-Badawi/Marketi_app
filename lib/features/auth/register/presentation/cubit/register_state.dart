abstract class RegisterState {}

class RegisterInitialState extends RegisterState {}

class RegisterLoadingState extends RegisterState {}

class RegisterErrorState extends RegisterState {
  final String message;
  RegisterErrorState(this.message);
}

class RegisterSuccessState extends RegisterState {
  final String message;
  RegisterSuccessState(this.message);
}
