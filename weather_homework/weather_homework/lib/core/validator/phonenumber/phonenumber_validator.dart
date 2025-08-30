import 'package:dartz/dartz.dart';

import '../../failure/value_failure.dart';

final RegExp turkeyPhoneNumberRegExp = RegExp(
  r'^\+?90\s?([0-9]{3})[-.\s]?([0-9]{3})[-.\s]?([0-9]{2})[-.\s]?([0-9]{2})$',
);

Either<ValueFailure<String>, String> validatePhoneNumber(String input) {
  if (turkeyPhoneNumberRegExp.hasMatch(input)) {
    return right("+" + input);
  } else {
    return left(const ValueFailure(failure: 'Geçersiz Telefon Numarası'));
  }
}
