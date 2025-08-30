import 'package:dartz/dartz.dart';
import '/core/error/unexpected_value_error.dart';
import '/core/failure/value_failure.dart';

abstract class ValueObject<T> {
  const ValueObject();

  Either<ValueFailure<T>, T> get value;

  Either<ValueFailure<T>, Unit> failureOrUnit() {
    return value.fold((failure) => left(failure), (r) => right(unit));
  }

  T getOrCrash() {
    return value.fold((failure) => throw UnExpectedValueError(failure), id);
  }

  bool isValid() => value.isRight();

  @override
  bool operator ==(covariant ValueObject<T> other) {
    if (identical(other, this)) return true;

    return other.value == value;
  }

  @override
  String toString() {
    return 'Value($value)';
  }

  @override
  int get hashCode => value.hashCode;
}
