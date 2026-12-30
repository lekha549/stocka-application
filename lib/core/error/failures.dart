/// Domain-level failure representations returned across architecture boundaries.
sealed class Failure {
  const Failure(this.message);

  final String message;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is Failure &&
          other.message == message);

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() => message;
}

final class CacheFailure extends Failure {
  const CacheFailure([super.message = 'A local data error occurred.']);
}

final class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = 'The requested item was not found.']);
}

final class ValidationFailure extends Failure {
  const ValidationFailure([super.message = 'Invalid input provided.']);
}
