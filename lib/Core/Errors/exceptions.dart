class ServerException implements Exception {
  final String message;
  ServerException(this.message);
}

class ConnectionException implements Exception {
  final String message;
  ConnectionException(this.message);
}

class BusinessException implements Exception {
  final String message;
  final List<String>? details;
  BusinessException(this.message, {this.details});
}
