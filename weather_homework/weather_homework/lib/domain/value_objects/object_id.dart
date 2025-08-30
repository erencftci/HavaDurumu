import 'package:dartz/dartz.dart';
import '/core/failure/value_failure.dart';
import '/core/validator/object_id/object_id_validator.dart';
import '/core/value_object/value_object.dart';

class ObjectID extends ValueObject<String> {
  factory ObjectID(String id) => ObjectID._(validateObjectID(id));

  const ObjectID._(this.value);

  @override
  final Either<ValueFailure<String>, String> value;
}
