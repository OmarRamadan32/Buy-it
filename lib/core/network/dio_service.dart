import 'package:api_auth_test/core/network/api_service.dart';
import 'package:api_auth_test/core/network/auth_interceptor.dart';
import 'package:api_auth_test/core/storage/token_storage.dart';
import 'package:dio/dio.dart';

class DioService implements ApiService<Response> {
  late final Dio dio;
  static final String baseUrl = "https://dummyjson.com/";

  @override
  Future<Response> getMethod(String endPoints, {Options? options,  Map<String, dynamic>? queryParameters}) async {
    final Future<Response> response = dio.get(endPoints, options: options,
    queryParameters: queryParameters
    );
    return await response;
  }
    @override
  Future<Response> postMethod({
    required String endPoints,
    required Map<String, dynamic> data,
    Options? options,
  }) async {
    final Future<Response> response = dio.post(
      data: data,
      endPoints,
      options: options,
    );
    return await response;
  }

  DioService({required TokenStorage tokenStorage}) {
    dio = Dio(BaseOptions(baseUrl: baseUrl));

    dio.interceptors.add(AuthInterceptor(dio: dio, tokenStorage: tokenStorage));
  }
}
