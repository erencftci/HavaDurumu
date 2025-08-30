import 'package:dartz/dartz.dart';
import '/core/failure/value_failure.dart';
import '/core/validator/password/password_validator.dart';
import '/core/value_object/value_object.dart';

class Password extends ValueObject<String> {
  factory Password(String? input) {
    assert(input != null);
    return Password._(validatePassword(input!));
  }
  const Password._(this.value);

  @override
  final Either<ValueFailure<String>, String> value;
}
