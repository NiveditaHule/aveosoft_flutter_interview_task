import 'package:dio/dio.dart';

String getErrorMessage(Object e) {
  if (e is DioException) {
    return e.message ?? 'Something went wrong';
  }
  return 'Unexpected error: ${e.toString()}';
}