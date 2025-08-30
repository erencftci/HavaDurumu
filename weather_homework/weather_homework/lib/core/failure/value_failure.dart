import 'package:equatable/equatable.dart';

class ValueFailure<T> extends Equatable {
  final T failure;

  const ValueFailure({required this.failure});

  T get errorMessage => this.failure;

  @override
  bool operator ==(dynamic other) {
    return identical(other, this) ||
        (other.runtimeType == runtimeType &&
            other is T &&
            (identical(other, this)));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @override
  List<Object?> get props => [failure];
}
