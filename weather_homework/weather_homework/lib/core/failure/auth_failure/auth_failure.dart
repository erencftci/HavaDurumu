abstract class IAuthFailure<T> {
  final T errorMessage;
  IAuthFailure({required this.errorMessage});

  T get message => errorMessage;
}

class LoginAuthFailure extends IAuthFailure {
  LoginAuthFailure({required super.errorMessage});
}
