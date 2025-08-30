import 'package:dartz/dartz.dart';
import '/core/failure/value_failure.dart';

Either<ValueFailure<String>, String> validatePassword(String input) {
  if (input.length >= 6) {
    return right(input);
  } else {
    return left(
        const ValueFailure(failure: 'Şifre en az 6 karakter içermelidir.'));
  }
}

Either<ValueFailure<String>, String> validateStrongPassword(String input) {
  final RegExp passwordRegex = RegExp(r'^(?=.*[A-Z])(?=.*\d)(?=.*[@*!]).+');

  if (passwordRegex.hasMatch(input) && input.length >= 8) {
    return right(input);
  } else {
    return left(ValueFailure(
        failure: passwordRegex.hasMatch(input)
            ? 'Şifre en az 8 karakter içermelidir.'
            : 'Şifrenizde en az bir büyük harf ve rakam bulundurmak zorunda.'));
  }
}
