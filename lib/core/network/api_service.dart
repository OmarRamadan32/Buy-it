import 'package:dio/dio.dart';

abstract class ApiService<T> {
  Future<T> getMethod(
    String endPoints, {
    Options? options,
    Map<String, dynamic> queryParameters,
  });
  Future<T> postMethod({
    required String endPoints,
    required Map<String, dynamic> data,
    Options? options,
  });
}
