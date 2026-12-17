import 'package:dio/dio.dart';
import '../error/failures.dart';

Failure handleDioException(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.sendTimeout:
      return const NetworkFailure('Connection timed out. Check your internet.');
    case DioExceptionType.connectionError:
      return const NetworkFailure('No internet connection.');
    case DioExceptionType.badResponse:
      final code = e.response?.statusCode;
      final msg = e.response?.data?['status_message'] ?? 'Server error';
      return ServerFailure(msg, statusCode: code);
    default:
      return UnknownFailure(e.message ?? 'Unknown error');
  }
}
