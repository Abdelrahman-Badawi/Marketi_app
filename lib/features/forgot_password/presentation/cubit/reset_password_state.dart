abstract class ForgotPasswordState {}

class ResetPasswordInitial extends ForgotPasswordState {}

// Send Code
class SendCodeLoading extends ForgotPasswordState {}

class SendCodeSuccess extends ForgotPasswordState {
  final String message;
  SendCodeSuccess(this.message);
}

class SendCodeError extends ForgotPasswordState {
  final String error;
  SendCodeError(this.error);
}

// Verify Code
class VerifyCodeLoading extends ForgotPasswordState {}

class VerifyCodeSuccess extends ForgotPasswordState {
  final String message;
  VerifyCodeSuccess(this.message);
}

class VerifyCodeError extends ForgotPasswordState {
  final String error;
  VerifyCodeError(this.error);
}

// Reset Password
class ResetPasswordLoading extends ForgotPasswordState {}

class ResetPasswordSuccess extends ForgotPasswordState {
  final String message;
  ResetPasswordSuccess(this.message);
}

class ResetPasswordError extends ForgotPasswordState {
  final String error;
  ResetPasswordError(this.error);
}
