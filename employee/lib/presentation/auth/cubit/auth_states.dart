abstract class AuthStates {}

class AuthInitialState extends AuthStates {}
class ChangeLanguageState extends AuthStates {}

class SwitchPasswordVisibility extends AuthStates {}

class SwitchAcceptTermsState extends AuthStates {}

class OnChangePageState extends AuthStates {}

class SendingOtpLoadingState extends AuthStates {}

class SendingOtpErrorState extends AuthStates {}

class SendingOtpSuccessState extends AuthStates {}

class VerifyingOtpLoadingState extends AuthStates {}


class VerifyingOtpErrorState extends AuthStates {}

class VerifyingOtpSuccessState extends AuthStates {}

class RegisterLoadingState extends AuthStates {}

class RegisterErrorState extends AuthStates {}

class RegisterSuccessState extends AuthStates {}
