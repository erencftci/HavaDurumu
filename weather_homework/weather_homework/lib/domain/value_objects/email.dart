import 'package:dartz/dartz.dart';
import '/core/failure/value_failure.dart';
import '/core/validator/email/email_validator.dart';
import '/core/value_object/value_object.dart';

class Email extends ValueObject<String> {
  factory Email(String input) => Email._(validateEmailAddress(input));

  const Email._(this.value);

  @override
  final Either<ValueFailure<String>, String> value;
}
