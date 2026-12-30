import 'package:stocka/core/utils/result.dart';

/// Contract implemented by every domain use case.
abstract interface class UseCase<T, Params> {
  Future<Result<T>> call(Params params);
}

/// Marker parameter class for use cases that accept no arguments.
final class NoParams {
  const NoParams();
}
