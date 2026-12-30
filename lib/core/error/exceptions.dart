/// Base exception thrown by data sources before mapping to domain failures.
sealed class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

final class CacheException extends AppException {
  const CacheException([super.message = 'Unable to access local storage.']);
}

final class NotFoundException extends AppException {
  const NotFoundException([super.message = 'Requested item was not found.']);
}

final class ValidationException extends AppException {
  const ValidationException([super.message = 'Provided data is invalid.']);
}
