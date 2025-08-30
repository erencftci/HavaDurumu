import 'package:dartz/dartz.dart';
import '/core/failure/value_failure.dart';

Either<ValueFailure<String>, String> validateObjectID(String id) {
  if (id.isNotEmpty) {
    return right(id);
  } else {
    return left(const ValueFailure(failure: 'Geçersiz OID'));
  }
}
