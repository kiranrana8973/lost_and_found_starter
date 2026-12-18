import 'package:fpdart/fpdart.dart';
import 'package:lost_and_found_starter/core/error/failure.dart';

abstract interface class UsecaseWithoutParams<T> {
  Future<Either<Failure, T>> call();
}

abstract interface class UsecaseWithParams<T, P> {
  Future<Either<Failure, T>> call(P params);
}
