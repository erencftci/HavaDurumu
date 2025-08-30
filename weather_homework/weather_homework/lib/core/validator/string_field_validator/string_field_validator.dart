import 'package:dartz/dartz.dart';

import '../../failure/value_failure.dart';

Either<ValueFailure<String>, String> validateStringField(String input) {
  if (input.isNotEmpty) {
    return right(input);
  } else {
    return left(const ValueFailure(failure: 'Boş Bırakamazsın'));
  }
}
