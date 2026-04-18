class ValidationException implements Exception {
  final List<String> messages;

  ValidationException(this.messages);

  @override
  String toString() => 'ValidationException: $messages';
}

class ApiException implements Exception {
  final String message;

  ApiException(this.message);

  @override
  String toString() => 'ApiException: $message';
}

class UnexpectedException implements Exception {
  final String message;

  UnexpectedException(this.message);

  @override
  String toString() => 'UnexpectedException: $message';
}
