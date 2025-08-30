import 'package:dartz/dartz.dart';

import '../../failure/value_failure.dart';

Either<ValueFailure<String>, String> validateIDNumber(String id) {
  if (id.length == 11) {
    return right(id);
  } else {
    return left(const ValueFailure(failure: 'Geçersiz TC'));
  }
}
