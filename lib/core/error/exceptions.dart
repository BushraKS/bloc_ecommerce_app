class ServerException implements Exception {
  final String message;
  ServerException([this.message = 'ServerException']);
}

class CacheException implements Exception {
  final String message;
  CacheException([this.message = 'CacheException']);
}
