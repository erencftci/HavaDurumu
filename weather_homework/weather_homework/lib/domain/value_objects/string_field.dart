import 'package:dartz/dartz.dart';
import '/core/failure/value_failure.dart';
import '/core/value_object/value_object.dart';

import '../../core/validator/string_field_validator/string_field_validator.dart';

class StringField extends ValueObject<String> {
  factory StringField(String value) =>
      StringField._(validateStringField(value));

  const StringField._(this.value);

  @override
  final Either<ValueFailure<String>, String> value;
}
