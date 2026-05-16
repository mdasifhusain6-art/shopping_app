/// Custom exception tailored for handling simulated or real network errors 
/// occurring within providers like ProductsProvider.
class HttpException implements Exception {
  final String message;

  HttpException(this.message);

  @override
  String toString() {
    return 'HttpException: $message';
  }
}
