import 'package:dartz/dartz.dart';
import 'package:uuid/uuid.dart';

import '../../core/failure/value_failure.dart';
import '../../core/value_object/value_object.dart';

class UniqueId extends ValueObject<String> {
  @override
  // TODO: implement value
  Either<ValueFailure<String>, String> value;

  factory UniqueId() {
    return UniqueId._(right(const Uuid().v1()));
  }

  factory UniqueId.fromUniqueString(String uniqueID) {
    return UniqueId._(right(uniqueID));
  }

  UniqueId._(this.value);
}
